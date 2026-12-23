#!/usr/bin/env bash
# ThinkAPI Quickstart (curl) — OpenAI, Anthropic, and Native Gemini protocols
# Docs: https://thinkapi.ai/en/docs/endpoints
#
# Usage:
#   export THINKAPI_API_ROOT="https://<your-assigned-thinkapi-host>"
#   export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"
#   export THINKAPI_MODEL="<model-id>"           # optional; omit to only check usage & models
#   export THINKAPI_PROTOCOL="openai"            # openai | anthropic | gemini
#   ./examples/curl-quickstart.sh

set -euo pipefail

: "${THINKAPI_API_ROOT:?Set THINKAPI_API_ROOT from Workspace -> API keys -> API connection URLs}"
: "${THINKAPI_API_KEY:?Set THINKAPI_API_KEY (sk-ThinkAPI_...)}"

API_ROOT="${THINKAPI_API_ROOT%/}"
PROTOCOL="${THINKAPI_PROTOCOL:-openai}"

echo "==> 1. Account balance & key spending cap (unbilled)"
curl -sS -H "Authorization: Bearer ${THINKAPI_API_KEY}" \
  "${API_ROOT}/v1/usage"
echo -e "\n"

echo "==> 2. Available models for this key (unbilled)"
curl -sS -H "Authorization: Bearer ${THINKAPI_API_KEY}" \
  "${API_ROOT}/v1/models"
echo -e "\n"

if [[ -z "${THINKAPI_MODEL:-}" ]]; then
  echo "Tip: Set THINKAPI_MODEL=<model-id> (and optionally THINKAPI_PROTOCOL=openai|anthropic|gemini) to send a live request."
  exit 0
fi

case "${PROTOCOL}" in
  openai)
    echo "==> 3. OpenAI Responses API (${THINKAPI_MODEL})"
    curl -sS -i "${API_ROOT}/v1/responses" \
      -H "Authorization: Bearer ${THINKAPI_API_KEY}" \
      -H "Content-Type: application/json" \
      -d "{\"model\":\"${THINKAPI_MODEL}\",\"input\":\"Compute 19 + 23 and explain briefly.\",\"max_output_tokens\":256}"
    ;;
  anthropic)
    echo "==> 3. Anthropic Messages API (${THINKAPI_MODEL})"
    curl -sS -i "${API_ROOT}/v1/messages" \
      -H "x-api-key: ${THINKAPI_API_KEY}" \
      -H "anthropic-version: 2023-06-01" \
      -H "Content-Type: application/json" \
      -d "{\"model\":\"${THINKAPI_MODEL}\",\"max_tokens\":256,\"messages\":[{\"role\":\"user\",\"content\":\"Compute 19 + 23 and explain briefly.\"}]}"
    ;;
  gemini)
    echo "==> 3. Native Gemini API (${THINKAPI_MODEL})"
    curl -sS -i "${API_ROOT}/v1beta/models/${THINKAPI_MODEL}:generateContent" \
      -H "x-goog-api-key: ${THINKAPI_API_KEY}" \
      -H "Content-Type: application/json" \
      -d '{"contents":[{"parts":[{"text":"Compute 19 + 23 and explain briefly."}]}]}'
    ;;
  *)
    echo "Unsupported THINKAPI_PROTOCOL='${PROTOCOL}'. Expected: openai | anthropic | gemini" >&2
    exit 1
    ;;
esac
echo ""
