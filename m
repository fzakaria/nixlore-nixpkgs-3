From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.{langchain,langgraph,langsmith}: update and fixes
Date: Wed, 30 Dec 2026 01:50:49 +0000
Message-ID: <606194.c8206587347@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194#issuecomment-8206587347
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230015049.5a8RlwC5kK0-K_EJVpOia_s92mTwQo2JBZTGa3VyBro@z>

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 4ed21985230d0e30eb1d3bc42e0e4e05df2653ef → cec0dfabcdca0e4daf35fcdde0c3b26dc970091b
```sh
npb -s x86_64-linux -s aarch64-linux --base 4ed21985230d0e30eb1d3bc42e0e4e05df2653ef --head cec0dfabcdca0e4daf35fcdde0c3b26dc970091b
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 2 packages
- `python314Packages.nemo-relay`
- `python314Packages.shiny`

✅ → 🚫 · 1 package
- `python314Packages.great-tables`

❌ → ❌ · 8 packages
- `aider-chat-full`
- `aider-chat-with-bedrock`
- `aider-chat-with-browser`
- `aider-chat-with-help`
- `aider-chat-with-playwright`
- `lasuite-drive`
- `python314Packages.jupysql`
- `tftui`

🚫 → 🚫 · 4 packages
- `lasuite-docs.tests.login-and-create-doc`
- `lasuite-drive.tests.login-upload-and-download-file`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

✅ → ✅ · 59 packages (58 unique)
- `adscan`
- `aider-chat`
- `gnome-frog`
- `headroom`
- `humanbound`
- `langgraph-cli` = `python314Packages.langgraph-cli`
- `lasuite-docs`
- `lasuite-meet.tests.login-and-create-room`
- `lasuite-meet`
- `mlflow-server`
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.jupysql-plugin`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-chroma`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-core.tests.pytest`
- `python314Packages.langchain-core`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-fireworks`
- `python314Packages.langchain-google-genai`
- `python314Packages.langchain-groq`
- `python314Packages.langchain-huggingface`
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
- `python314Packages.langgraph-checkpoint-postgres`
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
- `python314Packages.mlflow`
- `python314Packages.ploomber-core`
- `python314Packages.posthog`
- `python314Packages.sagemaker-mlflow`
- `python314Packages.sphinx-llm`
- `python315Packages.langchain-protocol`
- `vectorcode`
- `vimPlugins.aider-nvim`
- `vimPlugins.vectorcode-nvim`

### `aarch64-linux`

✅ → ❌ · 2 packages
- `python314Packages.nemo-relay`
- `python314Packages.shiny`

✅ → 🚫 · 1 package
- `python314Packages.great-tables`

❌ → ❌ · 8 packages
- `aider-chat-full`
- `aider-chat-with-bedrock`
- `aider-chat-with-browser`
- `aider-chat-with-help`
- `aider-chat-with-playwright`
- `lasuite-drive`
- `python314Packages.jupysql`
- `tftui`

🚫 → 🚫 · 4 packages
- `lasuite-docs.tests.login-and-create-doc`
- `lasuite-drive.tests.login-upload-and-download-file`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

✅ → ✅ · 56 packages (55 unique)
- `adscan`
- `aider-chat`
- `gnome-frog`
- `humanbound`
- `langgraph-cli` = `python314Packages.langgraph-cli`
- `lasuite-docs`
- `lasuite-meet.tests.login-and-create-room`
- `lasuite-meet`
- `mlflow-server`
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.jupysql-plugin`
- `python314Packages.langchain-anthropic`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-azure-dynamic-sessions`
- `python314Packages.langchain-chroma`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-core.tests.pytest`
- `python314Packages.langchain-core`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-fireworks`
- `python314Packages.langchain-google-genai`
- `python314Packages.langchain-groq`
- `python314Packages.langchain-huggingface`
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
- `python314Packages.langgraph-checkpoint-postgres`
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
- `python314Packages.mlflow`
- `python314Packages.ploomber-core`
- `python314Packages.posthog`
- `python314Packages.sagemaker-mlflow`
- `python314Packages.sphinx-llm`
- `python315Packages.langchain-protocol`
- `vimPlugins.aider-nvim`
