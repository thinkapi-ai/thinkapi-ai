# Claude Code 接入 ThinkAPI 中转站指南

> 完整官方图文教程：[https://thinkapi.ai/zh/docs/claude-code](https://thinkapi.ai/zh/docs/claude-code)（English: [thinkapi.ai/en/docs/claude-code](https://thinkapi.ai/en/docs/claude-code)）

本指南适用于通过 **[ThinkAPI](https://thinkapi.ai/zh)** 在 **Claude Code CLI**、**VS Code 插件**、**JetBrains 插件** 及 **Claude Desktop（Code 标签页）** 中快速接入 Claude 模型。

---

## 1. 准备密钥与连接地址

1. 前往 [thinkapi.ai/auth/register](https://thinkapi.ai/auth/register) 注册并登录。
2. 打开 [工作台 → API 密钥](https://thinkapi.ai/app/keys)，创建一条绑定 Claude 服务分组（如 `Claude For Coding`、`Claude Max/Ultra`）的密钥（格式为 `sk-ThinkAPI_…`）。
3. 复制页面中的 **API 连接地址**（根地址，**不要**在末尾手动拼接 `/v1`，Claude Code 会自动拼接 `/v1/messages`）。

---

## 2. 配置 `~/.claude/settings.json`

编辑或创建 `~/.claude/settings.json`（模板见 [`../examples/claude-code.settings.json`](../examples/claude-code.settings.json)）：

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "<你的-thinkapi-根地址>",
    "ANTHROPIC_AUTH_TOKEN": "sk-ThinkAPI_xxxxxxxx"
  }
}
```

> **注意**：`ANTHROPIC_BASE_URL` 填写 ThinkAPI 工作台分配的根地址（例如 `https://<your-assigned-host>`），不要带末尾 `/v1`。

---

## 3. 配合 CC Switch 多配置切换

如果你同时使用多套账号或需要在 Claude Code、Claude Desktop、OpenAI Codex 之间一键切换服务分组与中转地址，推荐使用 **CC Switch**：

- 官方图文配置指南：[CC Switch 接入文档](https://thinkapi.ai/zh/docs/cc-switch)

---

## 4. 验证与排查

1. **检查密钥余额与模型列表（免费不计费）**：
   ```bash
   curl -sS -H "Authorization: Bearer $THINKAPI_API_KEY" "$THINKAPI_API_ROOT/v1/usage"
   curl -sS -H "Authorization: Bearer $THINKAPI_API_KEY" "$THINKAPI_API_ROOT/v1/models"
   ```
2. **查看实时服务状态与公开价格**：[24h 服务状态](https://thinkapi.ai/zh/status) · [公开模型目录与价格](https://thinkapi.ai/zh/pricing)
3. **单笔调用排查与常见报错**：每次请求均返回 `X-Request-Id`，可在 [ThinkAPI 工作台](https://thinkapi.ai/app) 按请求 ID 查看输入/输出/缓存 Token 明细；常见 401/403/404/429 与缓存失效见 [Claude Code 报错排障清单](https://thinkapi.ai/zh/guides/claude-code-429-401-troubleshooting) 与 [故障排查文档](https://thinkapi.ai/zh/docs/troubleshooting)。

---

[← 返回 ThinkAPI 主页](../README.md) · [立即注册 ThinkAPI →](https://thinkapi.ai/auth/register)
