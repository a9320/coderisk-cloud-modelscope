# 🔒 CodeRisk Agent

> **本地 AI 代码安全审计专家** — 四层流水线、三重交叉验证、零外部网络调用（可选）

## 核心能力

| 能力 | 说明 |
|------|------|
| 🛡️ 静态分析 | 27 条内置 CWE 规则 + Semgrep 扩展 + Taint 数据流追踪 |
| 🧠 AI 语义分析 | 云端 LLM（OpenAI/Anthropic/DeepSeek）或本地 Qwen2.5-Coder，理解代码逻辑发现逻辑漏洞 |
| ✅ 深度验证 | 工具确认 + CWE 知识库 + CVE 数据库三重交叉验证 |
| 📊 多格式报告 | Terminal / JSON / Markdown / SARIF 2.1.0 |
| 🧬 记忆学习 | 双记忆系统自动抑制误报、提升检出效率 |
| 🔒 隐私可控 | 云端 API 默认（开箱即用），本地 GPU 可选（完全离线） |

## 适用场景

- 🔴 企业代码安全审计（合规要求代码不出内网 → 切本地模式）
- 🟠 开源项目安全评估
- 🟡 C/Python 代码漏洞排查
- 🟢 CI/CD 安全门禁集成

## 硬件要求

| 模式 | CPU | GPU | 说明 |
|------|-----|-----|------|
| 云端模式 | ✅ 任意 | ❌ 不需要 | 调用 API，秒级完成 |
| 本地模式 | ✅ 推荐 | ✅ AMD ROCm | 完全离线，需要 20GB+ VRAM（32B 模型） |

## 安装

```bash
clawhub install code-risk-agent
```

## 配置 LLM（首次使用）

```bash
# 方案 A：OpenAI（默认，开箱即用）
export CODERISK_LLM_BACKEND=openai
export CODERISK_API_KEY=sk-...

# 方案 B：Anthropic Claude
export CODERISK_LLM_BACKEND=anthropic
export CODERISK_API_KEY=sk-ant-...

# 方案 C：DeepSeek
export CODERISK_LLM_BACKEND=deepseek
export CODERISK_API_KEY=sk-...

# 方案 D：本地 GPU（完全离线）
export CODERISK_LLM_BACKEND=local
export CODERISK_LOCAL_MODEL_PATH=/path/to/qwen2.5-coder-32b-instruct-q4_k_m.gguf
```

## 数据准备（可选，用于 CVE 查询）

```bash
python scripts/download_cve_data.py --years 2023 2024 2025 2026
python scripts/download_osv_data.py
```

## 使用示例

> "扫描 ./src/ 目录的安全漏洞"
> "审计这个 Python 项目的 CWE-78 风险"
> "生成 SARIF 格式的安全报告"
> "CWE-120 有什么已知的 CVE"

## 技术栈

- Python 3.10+
- MCP SDK
- Cloud LLM API（OpenAI / Anthropic / DeepSeek）
- 可选：llama.cpp (HIP/ROCm backend) + Qwen2.5-Coder-32B
- Semgrep（可选）
- Local SQLite CVE DB（可选）

---

**作者**: a9320 | **License**: MIT | **版本**: 1.0.0
