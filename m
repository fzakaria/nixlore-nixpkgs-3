From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opentelemetry-instrumentation-fastapi: disable broken tests
Date: Sun, 27 Dec 2026 00:31:42 +0000
Message-ID: <607096.c8107560724@nixpkgs.nixlore.dev>
In-Reply-To: <607096@nixpkgs.nixlore.dev>
References: <607096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607096#issuecomment-8107560724
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 0f8f12d4c8425b612de517e0de450f59a6f23a43 → b87c95eec44e0f568173b3a1a7c2ab36871145e7
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 0f8f12d4c8425b612de517e0de450f59a6f23a43 --head e4310ee9a3148ab9ee2f0aa2442cf1c558ac5e09 --patch e4310ee9a3148ab9ee2f0aa2442cf1c558ac5e09...b87c95eec44e0f568173b3a1a7c2ab36871145e7
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 1 package
- `python314Packages.chromadb`

🚫 → 🚫 · 11 packages (10 unique)
- `crewai` = `python314Packages.crewai`
- `hindsight-api-slim`
- `open-webui.tests.open-webui`
- `open-webui`
- `python314Packages.chromadb.tests.chromadb`
- `python314Packages.langchain-chroma`
- `python314Packages.llama-index-vector-stores-chroma`
- `romm.tests.romm`
- `romm`
- `seagoat`

🚫 → ✅ · 6 packages (5 unique)
- `docling-serve` = `python314Packages.docling-serve`
- `litellm.tests.litellm`
- `litellm`
- `vectorcode`
- `vimPlugins.vectorcode-nvim`

❌ → ✅ · 3 packages
- `python314Packages.opentelemetry-instrumentation-fastapi`
- `python314Packages.opentelemetry-instrumentation-sqlalchemy`
- `python315Packages.opentelemetry-instrumentation-sqlalchemy`

### `aarch64-linux`

🚫 → 🚫 · 4 packages
- `hindsight-api-slim`
- `open-webui.tests.open-webui`
- `romm.tests.romm`
- `romm`

🚫 → ✅ · 5 packages (4 unique)
- `docling-serve` = `python314Packages.docling-serve`
- `litellm.tests.litellm`
- `litellm`
- `open-webui`

❌ → ✅ · 3 packages
- `python314Packages.opentelemetry-instrumentation-fastapi`
- `python314Packages.opentelemetry-instrumentation-sqlalchemy`
- `python315Packages.opentelemetry-instrumentation-sqlalchemy`

### `aarch64-darwin`

🚫 → 🚫 · 10 packages
- `hindsight-api-slim`
- `litellm`
- `open-webui.tests.open-webui`
- `open-webui`
- `python314Packages.chromadb`
- `python314Packages.langchain-chroma`
- `python314Packages.llama-index-vector-stores-chroma`
- `seagoat`
- `vectorcode`
- `vimPlugins.vectorcode-nvim`

❌ → ✅ · 3 packages
- `python314Packages.opentelemetry-instrumentation-fastapi`
- `python314Packages.opentelemetry-instrumentation-sqlalchemy`
- `python315Packages.opentelemetry-instrumentation-sqlalchemy`

🚫 → ❔ · 1 package
- `litellm.tests.litellm`
