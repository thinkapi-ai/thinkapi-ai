"""Minimal OpenAI Python SDK quickstart for ThinkAPI.

Docs: https://thinkapi.ai/en/docs/quick-start

Install:
    pip install openai

Run:
    export THINKAPI_API_ROOT="https://<your-assigned-thinkapi-host>"
    export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"
    export THINKAPI_MODEL="<model-id>"
    python examples/python-openai.py
"""

import os
from openai import OpenAI


def main() -> None:
    api_root = os.environ["THINKAPI_API_ROOT"].rstrip("/")
    api_key = os.environ["THINKAPI_API_KEY"]
    model = os.environ["THINKAPI_MODEL"]

    # OpenAI-compatible SDKs use <API_ROOT>/v1
    client = OpenAI(
        api_key=api_key,
        base_url=f"{api_root}/v1",
    )

    response = client.responses.create(
        model=model,
        input="Compute 19 + 23 and explain the calculation in one sentence.",
        max_output_tokens=256,
    )
    print(response.output_text)


if __name__ == "__main__":
    main()
