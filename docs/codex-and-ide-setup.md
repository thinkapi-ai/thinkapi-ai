# OpenAI Codex / TRAE / Qoder / WorkBuddy 接入 ThinkAPI 中转站指南

> 客户端接入总览：[https://thinkapi.ai/zh/docs/clients](https://thinkapi.ai/zh/docs/clients)（English: [thinkapi.ai/en/docs/clients](https://thinkapi.ai/en/docs/clients)）

**[ThinkAPI](https://thinkapi.ai/zh)** 同时提供 **OpenAI 兼容协议（`/v1`）**、**Anthropic Messages 原生协议** 与 **Gemini 原生协议（`/v1beta`）**，可快速对接主流 AI 编程助手与 IDE。

---

## 1. Base URL 填写规则（避免最常见配置错误）

在 [工作台 → API 密钥](https://thinkapi.ai/app/keys) 复制你的专属 HTTPS 根地址（记为 `<API_ROOT>`）后，请按客户端类型填写：

| 客户端 / SDK 类型 | 填写的 Base URL | 认证请求头 |
| :--- | :--- | :--- |
| **OpenAI 兼容客户端**（Codex、TRAE、Qoder、OpenAI Python/Node SDK） | `<API_ROOT>/v1` | `Authorization: Bearer <key>` |
| **Anthropic 原生客户端**（Claude Code、Anthropic SDK） | `<API_ROOT>`（不加 `/v1`） | `x-api-key: <key>` 或 `Authorization: Bearer <key>` |
| **Gemini 原生客户端**（Google GenAI HTTP 请求） | `<API_ROOT>`（路径为 `/v1beta/models/...`） | `x-goog-api-key: <key>` |

> 详细说明见 [认证与连接地址文档](https://thinkapi.ai/zh/docs/authentication) 与 [接口端点参考](https://thinkapi.ai/zh/docs/endpoints)。

---

## 2. 各主流 AI 编程工具官方配置教程

- **OpenAI Codex**（CLI、IDE 插件、ChatGPT Desktop）：[查看官方 Codex 教程](https://thinkapi.ai/zh/docs/codex)
- **CC Switch**（Claude Code / Claude Desktop / Codex 统一配置管理）：[查看官方 CC Switch 教程](https://thinkapi.ai/zh/docs/cc-switch)
- **TRAE / TRAE CN**（自定义模型接口配置）：[查看官方 TRAE 教程](https://thinkapi.ai/zh/docs/trae)
- **Qoder**（AI 编程 IDE 接入）：[查看官方 Qoder 教程](https://thinkapi.ai/zh/docs/qoder)
- **WorkBuddy**（原生客户端 / OpenAI 兼容配置）：[查看官方 WorkBuddy 教程](https://thinkapi.ai/zh/docs/workbuddy)
- **OpenClaw / OpenCode**（多协议终端编码 Agent）：[OpenClaw 指南](https://thinkapi.ai/zh/guides/openclaw) · [OpenCode 指南](https://thinkapi.ai/zh/guides/opencode)
- **Cursor / Cline / Roo Code**（IDE 自定义 Base URL 与 Prompt Caching）：[Cursor 指南](https://thinkapi.ai/zh/guides/cursor) · [Cline / Roo Code 指南](https://thinkapi.ai/zh/guides/cline)
- **Gemini CLI / Cherry Studio**（Gemini 终端与多模型桌面客户端）：[Gemini CLI 指南](https://thinkapi.ai/zh/guides/gemini-cli) · [Cherry Studio 指南](https://thinkapi.ai/zh/guides/cherry-studio)
- **公开模型与价格 / 统一编程方案**：[公开模型目录与价格](https://thinkapi.ai/zh/pricing) · [AI 编程工具统一接入方案](https://thinkapi.ai/zh/solutions/coding-agents)

---

## 3. SDK 快速验证

可直接使用本仓库提供的脚本与示例验证连通性：

- 命令行多协议验证（OpenAI / Anthropic / Gemini）：[`../examples/curl-quickstart.sh`](../examples/curl-quickstart.sh)
- OpenAI Python SDK 示例：[`../examples/python-openai.py`](../examples/python-openai.py)

遇到任何配置问题，可查阅 [故障排查文档](https://thinkapi.ai/zh/docs/troubleshooting)、查看 [24 小时服务状态](https://thinkapi.ai/zh/status)，或在工作台 [提交工单](https://thinkapi.ai/app/tickets?new=1)（也可加入 QQ 群 `1121735697` 或联系邮箱 `support@thinkapi.ai`）。

---

[← 返回 ThinkAPI 主页](../README.md) · [立即注册 ThinkAPI →](https://thinkapi.ai/auth/register)
