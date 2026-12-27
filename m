From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: fix build on Darwin
Date: Sun, 27 Dec 2026 03:56:13 +0000
Message-ID: <607860.c8111304492@nixpkgs.nixlore.dev>
In-Reply-To: <607860@nixpkgs.nixlore.dev>
References: <607860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607860#issuecomment-8111304492
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 607860`
Commit: [`ffe32307837fa865095fd49f4b0dfffa2ec7d858`](https://github.com/NixOS/nixpkgs/commit/ffe32307837fa865095fd49f4b0dfffa2ec7d858) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffe32307837fa865095fd49f4b0dfffa2ec7d858..pull/607860/head))
Merge: [`49e31625aae2d9c8fe16bb953e28e4bcec058cff`](https://github.com/NixOS/nixpkgs/commit/49e31625aae2d9c8fe16bb953e28e4bcec058cff)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/52045117207/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 28 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- gpt-cli
- headroom
- hindsight-api-slim
- humanbound
- litellm
- mcp-clickhouse
- mcp-nixos
- open-webui
- oterm
- pdf-mcp
- powerview
- python314Packages.great-tables
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain-aws
- python314Packages.lida
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.shiny
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim
:white_check_mark: 11 packages built:

- agentsploit
- pentestgpt
- python314Packages.anthropic
- python314Packages.chatlas
- python314Packages.humanbound-firewall
- python314Packages.instructor
- python314Packages.langchain-anthropic
- python314Packages.llm-anthropic
- python314Packages.llmx
- python314Packages.nemo-relay
- python314Packages.outlines
