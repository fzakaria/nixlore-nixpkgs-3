From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Mon, 09 Nov 2026 12:56:45 +0000
Message-ID: <585287.c6740602622@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6740602622
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109125645.pOXwf-OzKYIszdGY5K-OHAtN9wYRwOFfSc8CB4yyb_k@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585287`
Commit: `9b3d91dbebfe30a1eb6863f5f085ef286aeb9527`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.garth
- python314Packages.garth

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 11 packages failed to build:

- python313Packages.crewai
- python313Packages.kserve
- python313Packages.outlines
- python313Packages.torchrl
- mistral-vibe
- python314Packages.openai-agents
- python313Packages.openai-agents
- python314Packages.crewai
- crewai
- vllm
- python313Packages.vllm

  ✅ 66 packages built:

- adscan
- pentestgpt
- pqc-scanner
- python313Packages.bacpypes3
- python313Packages.claude-agent-sdk
- python313Packages.codecarbon
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.dspy
- python313Packages.garminconnect
- mcp-server-fetch
- lean-lsp-mcp
- mcp-server-time
- minimax-coding-plan-mcp
- mcp-server-git
- agentsploit
- python313Packages.logfire-api
- minimax-mcp
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.pqc-audit
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python313Packages.pytorch-bench
- python313Packages.pywiim
- python313Packages.reptor
- garmindb
- garmin-grafana
- python314Packages.bacpypes3
- python314Packages.claude-agent-sdk
- python313Packages.logfire
- python313Packages.llm-sandbox
- python313Packages.logfire-sdk
- python314Packages.garminconnect
- litellm
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.logfire-sdk
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.llm-sandbox
- python313Packages.mcp
- python314Packages.mistralai
- python314Packages.pqc-audit
- python314Packages.pydantic-ai-harness
- python313Packages.mcpadapt
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.pywiim
- python314Packages.withings-sync
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.reptor
- python313Packages.mistralai
- reptor
- python314Packages.dspy
- oterm
- python314Packages.codecarbon
- python314Packages.docling-mcp
- seagoat
- python313Packages.withings-sync
- python314Packages.pytorch-bench
- docling-serve
- markitdown-mcp
- lasuite-docs
- python314Packages.docling-serve
- open-webui

---

python314Packages.openai-agents
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
/build/openai_agents-0.22.0/dist /build/openai_agents-0.22.0
Unpacking to: unpacked/openai_agents-0.22.0...OK
Repacking wheel as ./openai_agents-0.22.0-py3-none-any.whl...OK
/build/openai_agents-0.22.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - websockets&lt;17,&gt;=15.0 not satisfied by version 17.0.1</pre>
