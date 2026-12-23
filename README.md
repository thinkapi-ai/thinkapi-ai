<div align="center">
  <a href="https://thinkapi.ai/zh">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.svg" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.svg" />
      <img alt="ThinkAPI — AI 大模型 API 中转站与统一聚合平台（Claude / GPT / Gemini / DeepSeek / xAI / GLM / Kimi）" src="./assets/hero-light.svg" width="100%" />
    </picture>
  </a>

  <br />
  <br />

  <h3>一个平台，连接主流 AI 模型 · 稳定透明的 AI 大模型 API 中转站</h3>
  <p>
    支持 <strong>Claude</strong> / <strong>GPT (OpenAI)</strong> / <strong>Gemini</strong> / <strong>DeepSeek</strong> / <strong>xAI</strong> / <strong>GLM</strong> / <strong>Kimi</strong><br />
    原生适配 <strong>Claude Code</strong> · <strong>OpenAI Codex</strong> · <strong>CC Switch</strong> · <strong>OpenClaw</strong> · <strong>OpenCode</strong> · <strong>Cursor</strong> · <strong>Cline</strong> · <strong>TRAE</strong> · <strong>Qoder</strong> · <strong>WorkBuddy</strong>
  </p>

  <p>
    <a href="https://thinkapi.ai/auth/register"><img src="https://img.shields.io/badge/%E7%AB%8B%E5%8D%B3%E6%B3%A8%E5%86%8C-Get%20Started-315cf5?style=for-the-badge" alt="立即注册 ThinkAPI" /></a>
    <a href="https://thinkapi.ai/zh/pricing"><img src="https://img.shields.io/badge/%E6%A8%A1%E5%9E%8B%E4%B8%8E%E4%BB%B7%E6%A0%BC-Public%20Pricing-6366f1?style=for-the-badge" alt="公开模型与价格" /></a>
    <a href="https://thinkapi.ai/zh/docs"><img src="https://img.shields.io/badge/%E6%8E%A5%E5%85%A5%E6%96%87%E6%A1%A3-Docs-1e293b?style=for-the-badge" alt="接入文档" /></a>
    <a href="https://thinkapi.ai/zh/status"><img src="https://img.shields.io/badge/%E6%9C%8D%E5%8A%A1%E7%8A%B6%E6%80%81-24h%20Live-10b981?style=for-the-badge" alt="24h 服务状态" /></a>
    <a href="https://thinkapi.ai/zh/learn"><img src="https://img.shields.io/badge/%E5%85%8D%E8%B4%B9%E8%AF%BE%E7%A8%8B-AI%20Learn-0ea5e9?style=for-the-badge" alt="免费 AI 课程" /></a>
  </p>

  <p>
    <strong>简体中文</strong> · <a href="./README.en.md">English</a> ·
    <a href="https://thinkapi.ai/zh">官网首页</a> ·
    <a href="https://thinkapi.ai/zh/pricing">公开价格表</a> ·
    <a href="https://thinkapi.ai/zh/guides">客户端接入指南</a> ·
    <a href="https://thinkapi.ai/thinkspire">ThinkSpire 生图工坊</a> ·
    <a href="https://thinkapi.ai/zh/partners">合作返利</a> ·
    <a href="https://thinkapi.ai/llms.txt">llms.txt</a>
  </p>
</div>

---

## 什么是 ThinkAPI？

**[ThinkAPI](https://thinkapi.ai/zh)** 是一个面向个人开发者与团队的 **AI 大模型 API 中转站与统一聚合网关（Unified AI API Gateway）**：

> **一个 API 接入主流 AI 模型，统一管理密钥与用量，费用透明可查。**

无论你是需要为 **Claude Code / OpenAI Codex / TRAE / Qoder** 寻找稳定可用的 **Claude API 中转 / GPT API 中转 / Gemini API 中转**，还是希望在生产业务中用统一网关接入多家大模型并严格控制预算，ThinkAPI 都提供开箱即用的接口协议、按次可追溯的账单明细以及公开透明的服务可用性监控。

---

## 为什么选择 ThinkAPI API 中转站？

| 开发者选 API 中转站最关心的问题 | ThinkAPI 的解决方案 |
| :--- | :--- |
| **多模型切换繁琐、账单分散** | 一个账号统一接入 **Claude / OpenAI GPT / Google Gemini / DeepSeek / xAI / 智谱 GLM / Kimi**，通过**服务分组（Service Groups）**清晰划分可用模型与倍率。 |
| **原生编程工具兼容性差** | 除标准 **OpenAI 兼容协议（`/v1`）** 外，完整支持 **Anthropic Messages 原生协议（`/v1/messages`）**、**OpenAI Responses / WebSocket** 与 **Gemini 原生协议（`/v1beta`）**，并可按分组支持跨协议兼容。 |
| **计费不透明、担心黑箱扣费** | 每次请求返回 32 位 `X-Request-Id`，在[工作台](https://thinkapi.ai/app)可逐笔核查输入、输出、推理与缓存 Token 的精确结算明细；`/v1/usage` 与 `/v1/models` 查询免费不计费。 |
| **密钥泄漏或脚本死循环刷爆余额** | 支持按项目/环境独立签发密钥（`sk-ThinkAPI_…`），每个 Key 均可单独设置**美元消费上限**、**有效期**、**绑定服务分组**并随时一键启停。 |
| **中转站稳不稳定只能靠猜** | 公开的 **[24 小时实时服务状态页](https://thinkapi.ai/zh/status)** 以每 5 分钟为粒度展示各服务分组的健康状态与异常记录，服务如何，有迹可循。 |

---

## 支持的大模型与接口协议

ThinkAPI 通过**服务分组**组织模型接入（公开状态页包含 `Claude Max/Ultra`、`Claude For Coding`、`Claude For WorkBuddy`、`GPT Pro`、`GPT Business`、`GPT Team`、`OpenAI API`、`Gemini Ultra`、`DeepSeek`、`GLM`、`Kimi` 等多个分组，无需登录即可浏览 **[公开模型目录与价格](https://thinkapi.ai/zh/pricing)**）：

| 模型提供商 | 支持协议 | 认证请求头 | 核心接口端点 |
| :--- | :--- | :--- | :--- |
| **Anthropic (Claude)** | Anthropic Messages 原生协议 | `x-api-key: <key>` + `anthropic-version: 2023-06-01` | `POST /v1/messages`（流式支持）、`POST /v1/messages/count_tokens` |
| **OpenAI (GPT)** | OpenAI 兼容协议（`/v1`） | `Authorization: Bearer <key>` | `POST /v1/responses`、`POST /v1/chat/completions`、`GET /v1/responses`（WebSocket）、`POST /v1/embeddings`、`POST /v1/images/generations` |
| **Google (Gemini)** | Gemini 原生协议（`/v1beta`） | `x-goog-api-key: <key>` | `POST /v1beta/models/{model}:generateContent`、`:streamGenerateContent?alt=sse`、`:countTokens`、`:embedContent` |
| **DeepSeek / xAI / 智谱 GLM / Kimi** | OpenAI 兼容 / 统一网关协议 | `Authorization: Bearer <key>` | 按所选服务分组路由至 `/v1/chat/completions`、`/v1/responses` 或对应原生接口 |

> 完整接口说明与响应头（`X-Request-Id`、`X-ThinkAPI-Error-Code`、`X-Should-Retry` 等）请查看 [官方接口端点文档](https://thinkapi.ai/zh/docs/endpoints)。

---

## AI 编程工具与客户端一键接入

无需魔改代码，按照官方图文文档 2 分钟即可完成中转配置：

| 工具 / 客户端 | 适用场景 | 本仓库速查 | 官方图文教程 |
| :--- | :--- | :--- | :--- |
| **Claude Code** | 终端 CLI、VS Code、JetBrains、Claude Desktop（Code 标签页） | [Claude Code 速查](./docs/claude-code-setup.md) | [官网教程](https://thinkapi.ai/zh/docs/claude-code) |
| **OpenAI Codex** | Codex CLI、IDE 插件、ChatGPT Desktop | [Codex / IDE 速查](./docs/codex-and-ide-setup.md) | [官网教程](https://thinkapi.ai/zh/docs/codex) |
| **CC Switch** | Claude Code / Claude Desktop / Codex 多配置一键切换 | [配置说明](./docs/claude-code-setup.md#3-配合-cc-switch-多配置切换) | [官网教程](https://thinkapi.ai/zh/docs/cc-switch) |
| **TRAE / TRAE CN** | AI IDE 自定义 OpenAI 兼容模型接入 | [Codex / IDE 速查](./docs/codex-and-ide-setup.md) | [官网教程](https://thinkapi.ai/zh/docs/trae) |
| **Qoder** | AI 编程 IDE 自定义接口接入 | [Codex / IDE 速查](./docs/codex-and-ide-setup.md) | [官网教程](https://thinkapi.ai/zh/docs/qoder) |
| **WorkBuddy** | 原生客户端与 OpenAI 兼容配置 | [Codex / IDE 速查](./docs/codex-and-ide-setup.md) | [官网教程](https://thinkapi.ai/zh/docs/workbuddy) |
| **OpenClaw / OpenCode** | 多协议终端编码 Agent 配置与避坑 | [客户端接入指南](https://thinkapi.ai/zh/guides) | [OpenClaw](https://thinkapi.ai/zh/guides/openclaw) · [OpenCode](https://thinkapi.ai/zh/guides/opencode) |
| **Cursor / Cline / Roo Code** | IDE 自定义 Base URL 与 Prompt Caching | [客户端接入指南](https://thinkapi.ai/zh/guides) | [Cursor](https://thinkapi.ai/zh/guides/cursor) · [Cline / Roo Code](https://thinkapi.ai/zh/guides/cline) |
| **Gemini CLI / Cherry Studio** | Gemini 终端与多模型桌面客户端 | [客户端接入指南](https://thinkapi.ai/zh/guides) | [Gemini CLI](https://thinkapi.ai/zh/guides/gemini-cli) · [Cherry Studio](https://thinkapi.ai/zh/guides/cherry-studio) |

> 常见报错排查：[Claude Code 401 / 403 / 404 / 429 与缓存失效排查清单](https://thinkapi.ai/zh/guides/claude-code-429-401-troubleshooting) · [Python / TypeScript SDK 示例](https://thinkapi.ai/zh/guides/python-typescript-sdk) · [AI 编程工具统一接入方案](https://thinkapi.ai/zh/solutions/coding-agents)

---

## 3 分钟快速开始

### 第 1 步：获取 API 密钥与专属连接地址

1. 访问 **[thinkapi.ai/auth/register](https://thinkapi.ai/auth/register)** 注册账号。
2. 进入 **[工作台 → API 密钥](https://thinkapi.ai/app/keys)** 创建密钥（`sk-ThinkAPI_…`），并复制页面中分配的 HTTPS **API 连接地址**（记作 `THINKAPI_API_ROOT`）。
   - **OpenAI 兼容 SDK / 客户端（Codex、TRAE、Qoder 等）**：填写 `$THINKAPI_API_ROOT/v1`
   - **Anthropic Messages（Claude Code）与原生 Gemini 请求**：直接填写根地址 `$THINKAPI_API_ROOT`

### 第 2 步：在 Claude Code 中使用（`~/.claude/settings.json`）

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "<你的-thinkapi-根地址>",
    "ANTHROPIC_AUTH_TOKEN": "sk-ThinkAPI_xxxxxxxx"
  }
}
```

### 第 3 步：使用 `curl` 验证连通性、查余额与发起调用

```bash
export THINKAPI_API_ROOT="<你的-thinkapi-根地址>"
export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"

# 1. 查询余额与密钥消费上限（免费不计费）
curl -sS -H "Authorization: Bearer $THINKAPI_API_KEY" "$THINKAPI_API_ROOT/v1/usage"

# 2. 查看当前密钥可用模型列表（免费不计费）
curl -sS -H "Authorization: Bearer $THINKAPI_API_KEY" "$THINKAPI_API_ROOT/v1/models"

# 3. 发起 OpenAI Responses API 请求
curl -sS -i "$THINKAPI_API_ROOT/v1/responses" \
  -H "Authorization: Bearer $THINKAPI_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"<model-id>","input":"用一句话介绍统一 AI 模型网关的优势。","max_output_tokens":256}'
```

更多可直接运行的接入示例见 [`./examples/`](./examples/)：
- [`examples/curl-quickstart.sh`](./examples/curl-quickstart.sh) — 一键测试余额查询、模型列表，并支持 OpenAI / Anthropic / Gemini 三种协议调用
- [`examples/python-openai.py`](./examples/python-openai.py) — OpenAI Python SDK 最小接入示例
- [`examples/claude-code.settings.json`](./examples/claude-code.settings.json) — Claude Code 配置文件模板

---

## ThinkSpire · AI 创意生图工坊

**[ThinkSpire](https://thinkapi.ai/thinkspire)**（仓库：[`thinkapi-ai/Thinkspire`](https://github.com/thinkapi-ai/Thinkspire)）是 ThinkAPI 全新上线的 **AI 创意生图与图像编辑工坊**，与 ThinkAPI 账号余额、服务分组定价和免费生图教程深度打通：

- **三大创作模式**：文生图、多参考图生图、**HTML5 蒙版局部重绘**（不支持蒙版的模型自动切换为指令局部重绘）
- **创作流版本对比**：按 `V1 / V2 / V3…` 管理迭代分支，支持单图、并排对比与滑块对比，一键标星/定稿并导出同款 **API JSON**
- **AI 提示词辅助与 `[变量]` 配方**：支持 AI 帮改、中英互译、以图反推、风格芯片与结构化配方模板，生图与提示词辅助密钥独立隔离
- **直达体验**：[灵感画廊](https://thinkapi.ai/thinkspire) · [创作画布](https://thinkapi.ai/thinkspire/studio) · [提示词配方](https://thinkapi.ai/thinkspire/recipes) · [免费 AI 生图教程](https://thinkapi.ai/zh/learn/image-generation)

---

## 开源工具与生态仓库

| 仓库 | 定位与核心能力 | 技术栈 |
| :--- | :--- | :--- |
| **[`Thinkspire`](https://github.com/thinkapi-ai/Thinkspire)** | **ThinkAPI 创意生图工坊**：文生图 / 图生图 / 蒙版重绘 / 版本对比 / `[变量]` 配方介绍，以及 OpenAI & Gemini 生图 API 示例 | Web Studio · Python · curl |
| **[`thinkapi-cli`](https://github.com/thinkapi-ai/thinkapi-cli)** | 零依赖命令行诊断工具：查余额（`/v1/usage`）、列模型（`/v1/models`）、测延迟、验证三大协议与 `doctor` 本地体检 | Python 3.9+（标准库） |
| **[`claude-code-codex-setup`](https://github.com/thinkapi-ai/claude-code-codex-setup)** | Claude Code / OpenAI Codex / CC Switch / TRAE / Qoder / WorkBuddy 安全配置脚本与模板（自动备份、无损合并、Base URL 纠错） | Bash · JSON · TOML |
| **[`ai-api-sdk-examples`](https://github.com/thinkapi-ai/ai-api-sdk-examples)** | 多语言生产接入示例：OpenAI Responses/Chat 流式、Anthropic Messages、Gemini 原生、`X-Request-Id` 追踪与重试 | Python · TypeScript · Go · curl |

---

## 免费 AI 学习中心（无需登录）

如果你刚接触 AI 编程或大模型 API，欢迎免费浏览 **[ThinkAPI 学习中心](https://thinkapi.ai/zh/learn)**（**6 门互动课程 · 46 节内容**，无需注册登录即可学习）：

- **AI 基础** · **提示词工程** · **Vibe Coding** · **AI 图像生成** · **职场 AI 实战** · **使用 API 构建应用（Python）**
- 配套提供概念科普、互动实验、提示词模板库与速查表。

---

## 常见问题（FAQ）

<details>
<summary><strong>1. ThinkAPI 支持哪些协议？需要修改现有代码吗？</strong></summary>

不需要重写业务代码。ThinkAPI 同时支持 **OpenAI 兼容协议（`/v1/chat/completions`、`/v1/responses`、`/v1/embeddings`、`/v1/images/generations`）**、**Anthropic Messages 原生协议（`/v1/messages`）** 以及 **Google Gemini 原生协议（`/v1beta`）**。只需替换 Base URL 与 API Key 即可完成迁移，详情见 [认证与连接地址文档](https://thinkapi.ai/zh/docs/authentication)。
</details>

<details>
<summary><strong>2. 如何查看具体模型清单与实时价格？</strong></summary>

无需登录即可直接访问 **[公开模型目录与价格](https://thinkapi.ai/zh/pricing)** 查阅公共服务分组支持的模型、兼容协议、上下文窗口、输入/输出与 Prompt Caching 缓存读取单价；登录后也可在 [工作台 → 模型与价格](https://thinkapi.ai/app/models) 查看专属分组，或调用免费的 `GET /v1/models` 接口查询当前密钥可用模型。详情见 [API 计费与成本指南](https://thinkapi.ai/zh/solutions/api-billing) 与 [计费文档](https://thinkapi.ai/zh/docs/billing)。
</details>

<details>
<summary><strong>3. 如何确认当前中转站服务是否稳定？遇到报错怎么排查？</strong></summary>

可随时打开公开的 [24 小时服务状态页](https://thinkapi.ai/zh/status) 查看各服务分组最近 24 小时（每 5 分钟粒度）的运行状态。调用异常时，可通过响应头中的 `X-Request-Id`、`X-ThinkAPI-Error-Code` 和 [故障排查文档](https://thinkapi.ai/zh/docs/troubleshooting) 快速定位原因，也可在工作台直接 [提交工单](https://thinkapi.ai/app/tickets?new=1)。
</details>

<details>
<summary><strong>4. 可以给不同项目或团队成员分别限制额度吗？</strong></summary>

可以。在 [API 密钥管理](https://thinkapi.ai/app/keys) 中可为每个应用、开发机或成员签发独立 Key，分别绑定服务分组、设定累计美元消费上限和到期时间，所有 Key 共享账户余额且可随时启停。
</details>

---

## 官方入口与交流群

| 资源 | 链接 / 联系方式 |
| :--- | :--- |
| **官网与价格** | [thinkapi.ai](https://thinkapi.ai/zh) · [公开模型与价格](https://thinkapi.ai/zh/pricing) · [立即注册](https://thinkapi.ai/auth/register) · [登录工作台](https://thinkapi.ai/app) |
| **官方文档** | [快速开始](https://thinkapi.ai/zh/docs/quick-start) · [认证与地址](https://thinkapi.ai/zh/docs/authentication) · [接口端点](https://thinkapi.ai/zh/docs/endpoints) · [客户端接入](https://thinkapi.ai/zh/docs/clients) · [扩展客户端与 SDK 指南](https://thinkapi.ai/zh/guides) · [计费说明](https://thinkapi.ai/zh/docs/billing) · [故障排查](https://thinkapi.ai/zh/docs/troubleshooting) |
| **专题方案** | [Claude API](https://thinkapi.ai/zh/solutions/claude-api) · [GPT API](https://thinkapi.ai/zh/solutions/gpt-api) · [Gemini API](https://thinkapi.ai/zh/solutions/gemini-api) · [AI 编程工具接入](https://thinkapi.ai/zh/solutions/coding-agents) · [DeepSeek / GLM / Kimi](https://thinkapi.ai/zh/solutions/domestic-models) · [AI 生图 API](https://thinkapi.ai/zh/solutions/image-api) · [API 计费指南](https://thinkapi.ai/zh/solutions/api-billing) |
| **实时状态 & 学习** | [24h 服务状态监控](https://thinkapi.ai/zh/status) · [免费 AI 学习中心](https://thinkapi.ai/zh/learn) · [邀请返利与创作者合作](https://thinkapi.ai/zh/partners) |
| **AI 机读索引（GEO）** | [`llms.txt`](https://thinkapi.ai/llms.txt) · [`llms-full.txt`](https://thinkapi.ai/llms-full.txt) · [`sitemap.xml`](https://thinkapi.ai/sitemap.xml)（全部文档与指南均提供同名 `.md` 端点） |
| **联系与社群** | [联系我们](https://thinkapi.ai/zh/contact) · [提交工单](https://thinkapi.ai/app/tickets?new=1) · 邮箱：[support@thinkapi.ai](mailto:support@thinkapi.ai) · 微信：`_OnlyAppleCanDo` · QQ 交流群：`1121735697` |

<div align="center">
  <br />
  <sub>© 2026 ThinkApiAI Inc · <a href="https://thinkapi.ai/zh/legal/terms">服务条款</a> · <a href="https://thinkapi.ai/zh/legal/usage-policy">使用政策</a></sub>
</div>
