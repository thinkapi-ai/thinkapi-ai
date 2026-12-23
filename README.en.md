<div align="center">
  <a href="https://thinkapi.ai/en">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.svg" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.svg" />
      <img alt="ThinkAPI — Think bigger. One platform for leading AI models" src="./assets/hero-light.svg" width="100%" />
    </picture>
  </a>

  <br />
  <br />

  <h3>One Platform for Leading AI Models · Unified AI API Gateway</h3>
  <p>
    Access <strong>Claude</strong> · <strong>OpenAI (GPT)</strong> · <strong>Gemini</strong> · <strong>DeepSeek</strong> · <strong>xAI</strong> · <strong>GLM</strong> · <strong>Kimi</strong><br />
    First-class guides for <strong>Claude Code</strong> · <strong>OpenAI Codex</strong> · <strong>CC Switch</strong> · <strong>OpenClaw</strong> · <strong>OpenCode</strong> · <strong>Cursor</strong> · <strong>Cline</strong> · <strong>TRAE</strong> · <strong>Qoder</strong> · <strong>WorkBuddy</strong>
  </p>

  <p>
    <a href="https://thinkapi.ai/auth/register"><img src="https://img.shields.io/badge/Get%20Started-Register-315cf5?style=for-the-badge" alt="Get Started" /></a>
    <a href="https://thinkapi.ai/en/pricing"><img src="https://img.shields.io/badge/Pricing-Public%20Catalog-6366f1?style=for-the-badge" alt="Models & Pricing" /></a>
    <a href="https://thinkapi.ai/en/docs"><img src="https://img.shields.io/badge/Docs-API%20Reference-1e293b?style=for-the-badge" alt="Docs" /></a>
    <a href="https://thinkapi.ai/en/status"><img src="https://img.shields.io/badge/Status-24h%20Live%20Health-10b981?style=for-the-badge" alt="Service Status" /></a>
    <a href="https://thinkapi.ai/en/learn"><img src="https://img.shields.io/badge/Learn-6%20Free%20Courses-0ea5e9?style=for-the-badge" alt="Learning Center" /></a>
  </p>

  <p>
    <a href="./README.md">简体中文</a> · <strong>English</strong> ·
    <a href="https://thinkapi.ai/en">Website</a> ·
    <a href="https://thinkapi.ai/en/pricing">Models &amp; Pricing</a> ·
    <a href="https://thinkapi.ai/en/guides">Client Guides</a> ·
    <a href="https://thinkapi.ai/thinkspire">ThinkSpire Studio</a> ·
    <a href="https://thinkapi.ai/en/partners">Partners</a> ·
    <a href="https://thinkapi.ai/llms.txt">llms.txt</a>
  </p>
</div>

---

## About ThinkAPI

**[ThinkAPI](https://thinkapi.ai/en)** is a unified AI model API gateway built for developers and teams: **one API for leading AI models, unified key & usage management, and transparent per-request billing.**

Whether you are integrating frontier LLMs into production backends or configuring AI coding tools such as **Claude Code** and **OpenAI Codex**, ThinkAPI provides native protocol support, granular key budgets, and public 24-hour service health monitoring in one workspace.

---

## Supported Providers & Protocols

ThinkAPI organizes model access into **Service Groups** across leading AI providers, supporting native API protocols and optional cross-protocol compatibility:

| Provider | Protocol / API Family | Auth Header | Primary Endpoints |
| :--- | :--- | :--- | :--- |
| **Anthropic** (Claude) | Anthropic Messages | `x-api-key: <key>` + `anthropic-version: 2023-06-01` | `POST /v1/messages`, `POST /v1/messages/count_tokens` |
| **OpenAI** (GPT) | OpenAI-compatible (`/v1`) | `Authorization: Bearer <key>` | `POST /v1/responses`, `POST /v1/chat/completions`, `GET /v1/responses` (WebSocket), `POST /v1/embeddings`, `POST /v1/images/generations` |
| **Google** (Gemini) | Native Gemini (`/v1beta`) | `x-goog-api-key: <key>` | `POST /v1beta/models/{model}:generateContent`, `:streamGenerateContent?alt=sse`, `:countTokens`, `:embedContent` |
| **DeepSeek** · **xAI** · **Zhipu AI (GLM)** · **Moonshot AI (Kimi)** | Unified Gateway / OpenAI-compatible | `Authorization: Bearer <key>` | Routed by Service Group via `/v1/chat/completions`, `/v1/responses`, or native protocol |

> **Free Gateway Utilities (Unbilled):** `GET /v1/models` (or `GET /v1beta/models`) lists models accessible to your key, and `GET /v1/usage` returns your account balance and key spending cap. See the full [Endpoints Reference](https://thinkapi.ai/en/docs/endpoints).

---

## Platform Highlights

- **Service Groups & Access Control** — Bind each API key to a dedicated service group (such as `Claude Max/Ultra`, `Claude For Coding`, `GPT Pro`, `Gemini Ultra`, `DeepSeek`, `GLM`, or `Kimi`) with clear model catalogs, group pricing multipliers, and protocol rules.
- **Granular API Key Management** — Issue separate keys per project (`sk-ThinkAPI_…`) with USD cumulative spending limits, expiration dates, and instant enable/disable controls in [API Keys](https://thinkapi.ai/app/keys).
- **Per-Request Tracing & Transparent Billing** — Track daily requests, token volume, and annual activity calendars in the [Workspace](https://thinkapi.ai/app). Every HTTP response includes a 32-hex `X-Request-Id` header so you can audit exact input, output, reasoning, and cache token settlement.
- **Service Health with 24h History** — Monitor live `Operational / Degraded / Outage` status and 5-minute granularity health history over the last 24 hours on the public [Service Status](https://thinkapi.ai/en/status) page.

---

## Quick Start

1. Register at [thinkapi.ai/auth/register](https://thinkapi.ai/auth/register) and generate an API key in **Workspace → API Keys**.
2. Copy your assigned HTTPS **API connection URL** (`THINKAPI_API_ROOT`):
   - **OpenAI-compatible SDKs / clients (Codex, TRAE, Qoder)**: use `$THINKAPI_API_ROOT/v1`
   - **Anthropic Messages (Claude Code) & Native Gemini**: use `$THINKAPI_API_ROOT` directly

```bash
export THINKAPI_API_ROOT="<your-thinkapi-root-url>"
export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"

# 1. Check account balance & key cap (unbilled)
curl -sS -H "Authorization: Bearer $THINKAPI_API_KEY" "$THINKAPI_API_ROOT/v1/usage"

# 2. List available models (unbilled)
curl -sS -H "Authorization: Bearer $THINKAPI_API_KEY" "$THINKAPI_API_ROOT/v1/models"

# 3. Call the OpenAI Responses API
curl -sS -i "$THINKAPI_API_ROOT/v1/responses" \
  -H "Authorization: Bearer $THINKAPI_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"<model-id>","input":"Explain unified AI gateways in one sentence.","max_output_tokens":256}'
```

Runnable templates in [`./examples/`](./examples/):
- [`examples/curl-quickstart.sh`](./examples/curl-quickstart.sh) — Usage check, model list, OpenAI Responses, Anthropic Messages, and native Gemini calls
- [`examples/python-openai.py`](./examples/python-openai.py) — Minimal OpenAI Python SDK quickstart
- [`examples/claude-code.settings.json`](./examples/claude-code.settings.json) — Claude Code configuration template

---

## ThinkSpire · AI Creative Image Studio

**[ThinkSpire](https://thinkapi.ai/thinkspire)** ([`thinkapi-ai/Thinkspire`](https://github.com/thinkapi-ai/Thinkspire)) is ThinkAPI's built-in **AI Creative Image Studio**, connected directly to your ThinkAPI account balance, service-group pricing, and free image generation course:

- **Three Studio Modes**: Text-to-Image, Multi-Reference Image-to-Image, and **HTML5 Mask Inpainting** (with automatic instruction-based local edit fallback for non-mask models)
- **Iterative Flows & Visual Diffing**: Track `V1 / V2 / V3…` branches, compare side-by-side or with an interactive before/after slider, and export the exact gateway **API JSON** payload
- **Prompt Assist & `[Variable]` Recipes**: AI Enhance, EN/ZH Translate, Reverse-Describe, style chips, parameterized recipes, and dual-purpose key isolation
- **Launch**: [Gallery](https://thinkapi.ai/thinkspire) · [Studio](https://thinkapi.ai/thinkspire/studio) · [Recipes](https://thinkapi.ai/thinkspire/recipes) · [Free Image Course](https://thinkapi.ai/en/learn/image-generation)

---

## Open-Source Tools & Starters

| Repository | Description | Stack |
| :--- | :--- | :--- |
| **[`Thinkspire`](https://github.com/thinkapi-ai/Thinkspire)** | **ThinkAPI Creative Image Studio**: Text/Ref/Mask image studio overview, `[variable]` prompt recipes, and OpenAI & Gemini image API examples | Web Studio · Python · curl |
| **[`thinkapi-cli`](https://github.com/thinkapi-ai/thinkapi-cli)** | Zero-dependency CLI for balance (`/v1/usage`), model listing, latency benchmarks, multi-protocol checks, and `doctor` diagnostics | Python 3.9+ (stdlib) |
| **[`claude-code-codex-setup`](https://github.com/thinkapi-ai/claude-code-codex-setup)** | Non-destructive setup scripts & templates for Claude Code, Codex, CC Switch, TRAE, Qoder, and WorkBuddy | Bash · JSON · TOML |
| **[`ai-api-sdk-examples`](https://github.com/thinkapi-ai/ai-api-sdk-examples)** | Multi-language SDK starters for OpenAI Responses/Chat streaming, Anthropic Messages, Native Gemini, and retry/`X-Request-Id` tracing | Python · TypeScript · Go · curl |

---

## Developer Tools & IDE Integrations

| Client / Tool | Environments | Official Guide |
| :--- | :--- | :--- |
| **Claude Code** | CLI, VS Code, JetBrains, Claude Desktop (Code tab) | [Claude Code Guide](https://thinkapi.ai/en/docs/claude-code) |
| **OpenAI Codex** | CLI, IDE integrations, ChatGPT Desktop | [Codex Guide](https://thinkapi.ai/en/docs/codex) |
| **CC Switch** | Multi-profile switching for Claude Code, Claude Desktop & Codex | [CC Switch Guide](https://thinkapi.ai/en/docs/cc-switch) |
| **WorkBuddy** | Native client & OpenAI-compatible setup | [WorkBuddy Guide](https://thinkapi.ai/en/docs/workbuddy) |
| **TRAE / TRAE CN** | AI IDE custom provider configuration | [TRAE Guide](https://thinkapi.ai/en/docs/trae) |
| **Qoder** | AI coding IDE integration | [Qoder Guide](https://thinkapi.ai/en/docs/qoder) |
| **OpenClaw / OpenCode** | Multi-protocol terminal coding agents | [OpenClaw](https://thinkapi.ai/en/guides/openclaw) · [OpenCode](https://thinkapi.ai/en/guides/opencode) |
| **Cursor / Cline / Roo Code** | IDE custom Base URL & Prompt Caching | [Cursor](https://thinkapi.ai/en/guides/cursor) · [Cline / Roo Code](https://thinkapi.ai/en/guides/cline) |
| **Gemini CLI / Cherry Studio** | Gemini CLI & multi-model desktop client | [Gemini CLI](https://thinkapi.ai/en/guides/gemini-cli) · [Cherry Studio](https://thinkapi.ai/en/guides/cherry-studio) |

> Troubleshooting & SDKs: [Claude Code 401/403/404/429 & Cache Checklist](https://thinkapi.ai/en/guides/claude-code-429-401-troubleshooting) · [Python / TypeScript SDK Examples](https://thinkapi.ai/en/guides/python-typescript-sdk) · [AI Coding Agents Solution](https://thinkapi.ai/en/solutions/coding-agents)

---

## Free AI Learning Center

Explore **[thinkapi.ai/en/learn](https://thinkapi.ai/en/learn)** — **6 interactive courses · 46 lessons** available for free with no sign-in required:
- **AI Basics** · **Prompt Engineering** · **Vibe Coding** · **Image Generation** · **AI at Work** · **Build with the API (Python)**

---

## Resources & Contact

| Resource | Link |
| :--- | :--- |
| **Pricing & Catalog** | [Public Models & Pricing](https://thinkapi.ai/en/pricing) (no sign-in required) · [Service Status](https://thinkapi.ai/en/status) |
| **Documentation** | [Quick Start](https://thinkapi.ai/en/docs/quick-start) · [Authentication](https://thinkapi.ai/en/docs/authentication) · [Endpoints](https://thinkapi.ai/en/docs/endpoints) · [Integration Guides](https://thinkapi.ai/en/guides) · [Billing](https://thinkapi.ai/en/docs/billing) · [Troubleshooting](https://thinkapi.ai/en/docs/troubleshooting) |
| **Solutions** | [Claude API](https://thinkapi.ai/en/solutions/claude-api) · [GPT API](https://thinkapi.ai/en/solutions/gpt-api) · [Gemini API](https://thinkapi.ai/en/solutions/gemini-api) · [AI Coding Agents](https://thinkapi.ai/en/solutions/coding-agents) · [DeepSeek / GLM / Kimi](https://thinkapi.ai/en/solutions/domestic-models) · [Image API](https://thinkapi.ai/en/solutions/image-api) · [API Billing](https://thinkapi.ai/en/solutions/api-billing) |
| **Ecosystem & GEO** | [Partners & Referrals](https://thinkapi.ai/en/partners) · [`llms.txt`](https://thinkapi.ai/llms.txt) · [`llms-full.txt`](https://thinkapi.ai/llms-full.txt) · [`sitemap.xml`](https://thinkapi.ai/sitemap.xml) |
| **Support & Community** | [Contact Page](https://thinkapi.ai/en/contact) · [Submit Ticket](https://thinkapi.ai/app/tickets?new=1) · Email: [support@thinkapi.ai](mailto:support@thinkapi.ai) · WeChat: `_OnlyAppleCanDo` · QQ Group: `1121735697` |

<div align="center">
  <br />
  <sub>© 2026 ThinkApiAI Inc · <a href="https://thinkapi.ai/en/legal/terms">Terms</a> · <a href="https://thinkapi.ai/en/legal/usage-policy">Usage Policy</a></sub>
</div>
