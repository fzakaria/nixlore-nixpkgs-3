From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opentelemetry-instrumentation-fastapi: disable broken tests
Date: Fri, 25 Dec 2026 22:10:23 +0000
Message-ID: <607096.c8077611858@nixpkgs.nixlore.dev>
In-Reply-To: <607096@nixpkgs.nixlore.dev>
References: <607096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607096#issuecomment-8077611858
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607096 --checkout commit`
Commit: `b87c95eec44e0f568173b3a1a7c2ab36871145e7`

---
### `aarch64-darwin`

  ❌ 9 packages failed to build:

- python314Packages.chromadb
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- litellm
- seagoat
- vectorcode
- vimPlugins.vectorcode-nvim
- open-webui
- hindsight-api-slim

  ✅ 3 packages built:

- python314Packages.opentelemetry-instrumentation-fastapi
- python314Packages.opentelemetry-instrumentation-sqlalchemy
- python315Packages.opentelemetry-instrumentation-sqlalchemy
