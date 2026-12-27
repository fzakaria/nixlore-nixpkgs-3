From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: fix build on Darwin
Date: Sun, 27 Dec 2026 04:42:35 +0000
Message-ID: <607860.c8112111779@nixpkgs.nixlore.dev>
In-Reply-To: <607860@nixpkgs.nixlore.dev>
References: <607860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607860#issuecomment-8112111779
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607860`
Commit: `ffe32307837fa865095fd49f4b0dfffa2ec7d858`

---
### `aarch64-darwin`

  ❌ 30 packages failed to build:

- gpt-cli
- headroom
- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-playwright
- litellm
- hindsight-api-slim
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-full
- mcp-clickhouse
- python314Packages.great-tables
- mcp-nixos
- oterm
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- humanbound
- python314Packages.jupysql-plugin
- python314Packages.nemo-relay
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.jupysql
- tftui
- python314Packages.shiny
- pdf-mcp
- python314Packages.lida
- powerview
- open-webui
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 9 packages built:

- agentsploit
- pentestgpt
- python314Packages.anthropic
- python314Packages.chatlas
- python314Packages.instructor
- python314Packages.humanbound-firewall
- python314Packages.llm-anthropic
- python314Packages.llmx
- python314Packages.outlines

---

gpt-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 0.4.3 in the output of the command /nix/store/wi04lyczb9jd1xkcl6i2522f43l4awhp-gpt-cli-0.4.3/bin/gpt --version
gpt-cli v0.4.3
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for gpt-cli
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>
