From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.opentelemetry-instrumentation-fastapi: disable broken tests
Date: Fri, 25 Dec 2026 01:39:46 +0000
Message-ID: <607096.c8052403038@nixpkgs.nixlore.dev>
In-Reply-To: <607096@nixpkgs.nixlore.dev>
References: <607096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607096#issuecomment-8052403038
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225013946.HtWA_MDtT6omv03fjPDWeXW1QiiwpCLUHQRu1owY3-M@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607096 --checkout commit`
Commit: `7008d8fd58a316723bf277d9af55977cd8f4fc64`

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- python314Packages.chromadb
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- seagoat
- vectorcode
- litellm
- vimPlugins.vectorcode-nvim
- hindsight-api-slim
- open-webui

  ✅ 1 package built:

- python314Packages.opentelemetry-instrumentation-fastapi
