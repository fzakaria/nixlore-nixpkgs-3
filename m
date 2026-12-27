From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: fix build on Darwin
Date: Sun, 27 Dec 2026 04:54:28 +0000
Message-ID: <607860.c8112305598@nixpkgs.nixlore.dev>
In-Reply-To: <607860@nixpkgs.nixlore.dev>
References: <607860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607860#issuecomment-8112305598
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f8763bd75959e4f224476cf920ce6a10a22a38d2 → ffe32307837fa865095fd49f4b0dfffa2ec7d858
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f8763bd75959e4f224476cf920ce6a10a22a38d2 --head ffe32307837fa865095fd49f4b0dfffa2ec7d858
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

🚫 → ❌ · 1 package
- `gpt-cli`

🚫 → 🚫 · 30 packages
- `aider-chat-full`
- `aider-chat-with-bedrock`
- `aider-chat-with-browser`
- `aider-chat-with-help`
- `aider-chat-with-playwright`
- `aider-chat`
- `headroom`
- `hindsight-api-slim`
- `humanbound`
- `litellm`
- `mcp-clickhouse.tests.mcp`
- `mcp-clickhouse`
- `mcp-nixos`
- `open-webui.tests.open-webui`
- `open-webui`
- `oterm`
- `pdf-mcp`
- `powerview`
- `python314Packages.great-tables`
- `python314Packages.jupysql-plugin`
- `python314Packages.jupysql`
- `python314Packages.langchain-aws`
- `python314Packages.lida`
- `python314Packages.ploomber-core`
- `python314Packages.posthog`
- `python314Packages.shiny`
- `tftui`
- `vectorcode`
- `vimPlugins.aider-nvim`
- `vimPlugins.vectorcode-nvim`

🚫 → ✅ · 11 packages
- `agentsploit`
- `pentestgpt`
- `python314Packages.chatlas`
- `python314Packages.humanbound-firewall`
- `python314Packages.instructor`
- `python314Packages.langchain-anthropic`
- `python314Packages.llm-anthropic.tests.llm-anthropic`
- `python314Packages.llm-anthropic`
- `python314Packages.llmx`
- `python314Packages.nemo-relay`
- `python314Packages.outlines`

❌ → ✅ · 1 package
- `python314Packages.anthropic`
