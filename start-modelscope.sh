#!/bin/bash
set -e

echo "========================================="
echo "  CodeRisk Cloud — 魔搭创空间启动"
echo "========================================="

# ── 1. 启动 Redis ──
echo "[1/4] 启动 Redis..."
redis-server --daemonize yes \
    --maxmemory 256mb \
    --maxmemory-policy allkeys-lru \
    --logfile /tmp/redis.log

# 等待 Redis 就绪
for i in $(seq 1 10); do
    if redis-cli ping 2>/dev/null | grep -q PONG; then
        echo "  ✅ Redis 已就绪"
        break
    fi
    echo "  等待 Redis... ($i/10)"
    sleep 1
done

# ── 2. 启动 FastAPI Gateway ──
echo "[2/4] 启动 FastAPI Gateway..."
cd /app
uvicorn app.main:app --host 0.0.0.0 --port 8000 --workers 1 &
API_PID=$!

# 等待 API 就绪
for i in $(seq 1 15); do
    if curl -s http://localhost:8000/health >/dev/null 2>&1; then
        echo "  ✅ FastAPI 已就绪 (PID: $API_PID)"
        break
    fi
    echo "  等待 FastAPI... ($i/15)"
    sleep 1
done

# ── 3. 启动 Celery Worker ──
echo "[3/4] 启动 Celery Worker..."
cd /app
celery -A app.tasks worker \
    --loglevel=info \
    --concurrency=${WORKER_CONCURRENCY:-2} \
    --logfile=/tmp/celery.log &
WORKER_PID=$!
echo "  ✅ Celery Worker 已启动 (PID: $WORKER_PID)"

# 给 Celery 一点启动时间
sleep 2

# ── 4. 启动 Streamlit Dashboard（前台主进程） ──
echo "[4/4] 启动 Streamlit Dashboard..."
echo "  🌐 端口: 7860"
echo "========================================="

exec streamlit run app/dashboard.py \
    --server.port=7860 \
    --server.address=0.0.0.0 \
    --server.headless=true \
    --browser.gatherUsageStats=false \
    --server.enableCORS=false \
    --server.enableXsrfProtection=false
