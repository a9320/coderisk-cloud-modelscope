# CodeRisk Cloud 🛡️

> AI 驱动的代码安全扫描平台 — 4-Agent 智能分析管线 + 本地 AMD GPU 推理支持

## ✨ 核心亮点

- **4-Agent 智能分析管线**：静态分析 → 语义理解 → 深度验证 → 报告生成
- **本地 AMD GPU 推理**：支持 MI300X/W7900，源码不出基础设施
- **实战验证**：92% 误报过滤率，覆盖 OWASP Top 10 漏洞类型
- **企业级输出**：SARIF（IDE 集成）+ PDF 审计报告 + GitHub Actions CI/CD
- **零配置上手**：上传 ZIP 或输入 GitHub 仓库地址即可扫描

## 🚀 在线体验

[👉 点击开始扫描](你的创空间URL)

## 🎯 它能做什么

1. **上传代码** — 支持 ZIP 上传或 GitHub 仓库 URL
2. **智能扫描** — 4 个 AI Agent 协同分析代码安全
3. **查看结果** — 漏洞按严重度分类，附带代码位置和修复建议
4. **导出报告** — JSON / SARIF / PDF 多格式输出

## 📊 技术架构

```
用户上传代码
    ↓
┌─────────────────────────────────────┐
│  Agent 1: Static Analysis           │ ← Semgrep + Tree-sitter
│  ↓                                  │
│  Agent 2: Semantic Analysis         │ ← LLM (DeepSeek/GLM)
│  ↓                                  │
│  Agent 3: Deep Verification         │ ← 污点分析 + 依赖扫描
│  ↓                                  │
│  Agent 4: Report Generation         │ ← SARIF + PDF + JSON
└─────────────────────────────────────┘
```

## 🔧 技术栈

| 组件 | 技术 |
|------|------|
| 后端 API | FastAPI + Celery + Redis |
| 前端 | Streamlit |
| 静态分析 | Semgrep + Tree-sitter |
| AI 推理 | DeepSeek V3 / GLM-5.2 / 本地 AMD GPU |
| 容器化 | Docker |
| CI/CD | GitHub Actions |

## 💡 使用场景

- **CI/CD 集成**：GitHub Actions 自动扫描 PR，安全问题直接评论
- **本地安全审计**：支持 AMD GPU 本地推理，代码不上传第三方
- **安全团队提效**：自动化 80% 体力活，人工聚焦高价值发现

## 🏆 赛事

- 2026 AMD AI DevMaster 全球黑客松 — Track 2
- 2026 DevNetwork [API + Cloud + AI] Hackathon
- AMD × 魔搭社区联合开发者激励计划

## 📄 License

MIT

---

**AI溢出安全实验室** · GitHub: [@a9320](https://github.com/a9320)
