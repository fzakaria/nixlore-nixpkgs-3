From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Thu, 31 Dec 2026 19:29:34 +0000
Message-ID: <606194.c8263532482@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-8263532482
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · c1cadaf0f7a4d936ef891d301f63febeddeeb1b8 → faba0aae32aaf7a33588a206c538b8df00127cd3
```sh
npb -s aarch64-darwin --base c1cadaf0f7a4d936ef891d301f63febeddeeb1b8 --head faba0aae32aaf7a33588a206c538b8df00127cd3
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

❌ → ❌ · 4 packages
- `aider-chat-with-bedrock`
- `aider-chat-with-playwright`
- `python314Packages.jupysql`
- `tftui`

🚫 → 🚫 · 19 packages
- `aider-chat-full`
- `aider-chat-with-browser`
- `aider-chat-with-help`
- `headroom`
- `humanbound`
- `mlflow-server`
- `python314Packages.daft`
- `python314Packages.great-tables`
- `python314Packages.langchain-chroma`
- `python314Packages.langchain-fireworks`
- `python314Packages.langchain-huggingface`
- `python314Packages.langgraph-checkpoint-postgres`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`
- `python314Packages.sagemaker-mlflow`
- `python314Packages.shiny`
- `vectorcode`
- `vimPlugins.vectorcode-nvim`

✅ → ✅ · 43 packages (42 unique)
- `aider-chat`
- `langgraph-cli` = `python314Packages.langgraph-cli`
- `python314Packages.databricks-sdk`
- `python314Packages.jupysql-plugin`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-core.tests.pytest`
- `python314Packages.langchain-core`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-google-genai`
- `python314Packages.langchain-groq`
- `python314Packages.langchain-mistralai`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-ollama`
- `python314Packages.langchain-openai`
- `python314Packages.langchain-perplexity`
- `python314Packages.langchain-protocol`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-tests`
- `python314Packages.langchain-text-splitters`
- `python314Packages.langchain-xai`
- `python314Packages.langchain`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-checkpoint-sqlite`
- `python314Packages.langgraph-checkpoint`
- `python314Packages.langgraph-prebuilt`
- `python314Packages.langgraph-runtime-inmem`
- `python314Packages.langgraph-sdk`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.langgraph`
- `python314Packages.langsmith`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.nemo-relay`
- `python314Packages.ploomber-core`
- `python314Packages.posthog`
- `python314Packages.sphinx-llm`
- `python315Packages.langchain-protocol`
- `vimPlugins.aider-nvim`
