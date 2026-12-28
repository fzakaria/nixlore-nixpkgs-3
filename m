From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-openai: disable test that expects httpx type
Date: Mon, 28 Dec 2026 00:13:01 +0000
Message-ID: <608142.c8134024936@nixpkgs.nixlore.dev>
In-Reply-To: <608142@nixpkgs.nixlore.dev>
References: <608142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608142#issuecomment-8134024936
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · abf9b7b703aa517e3e4af7e3292446396a0797d3 → 066deb5a39b20fb1dd16cc1a0bfe225a20ebdda1
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base abf9b7b703aa517e3e4af7e3292446396a0797d3 --head 110840b58d6acc3ad65bbbe1647dc9daa0b6d823 --patch 110840b58d6acc3ad65bbbe1647dc9daa0b6d823...066deb5a39b20fb1dd16cc1a0bfe225a20ebdda1
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 4 packages
- `mlflow-server`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

🚫 → ✅ · 14 packages
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-xai`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.sagemaker-mlflow`

❌ → ✅ · 1 package
- `python314Packages.langchain-openai`

### `aarch64-linux`

🚫 → 🚫 · 4 packages
- `mlflow-server`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`

🚫 → ✅ · 14 packages
- `python314Packages.daft`
- `python314Packages.databricks-sdk`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-xai`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`
- `python314Packages.sagemaker-mlflow`

❌ → ✅ · 1 package
- `python314Packages.langchain-openai`

### `aarch64-darwin`

🚫 → 🚫 · 6 packages
- `mlflow-server`
- `python314Packages.daft`
- `python314Packages.mlflow`
- `python314Packages.mmcv`
- `python314Packages.mmengine`
- `python314Packages.sagemaker-mlflow`

🚫 → ✅ · 12 packages
- `python314Packages.databricks-sdk`
- `python314Packages.langchain-aws`
- `python314Packages.langchain-classic`
- `python314Packages.langchain-community`
- `python314Packages.langchain-deepseek`
- `python314Packages.langchain-mongodb`
- `python314Packages.langchain-sail`
- `python314Packages.langchain-xai`
- `python314Packages.langgraph-checkpoint-mongodb`
- `python314Packages.langgraph-store-mongodb`
- `python314Packages.mlflow-skinny`
- `python314Packages.mlflow-tracing`

❌ → ✅ · 1 package
- `python314Packages.langchain-openai`
