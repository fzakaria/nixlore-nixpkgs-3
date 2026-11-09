From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Mon, 09 Nov 2026 07:41:58 +0000
Message-ID: <585287.c6734856455@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6734856455
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109074158.pwyXkdeiy75RHRqciwPCU8Lewj-HmMvD8kwee2Xiy8g@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585287`
Commit: `fa7b2b892211e42775dff0c2f4d082a3955e0260`

---
### `x86_64-linux`

  ❌ 21 packages failed to build:

- garmin-grafana
- garmindb
- python313Packages.garth
- python313Packages.garminconnect
- python313Packages.openai-agents
- mistral-vibe
- python313Packages.withings-sync
- python314Packages.garminconnect
- python314Packages.garth
- python314Packages.openai-agents
- crewai
- python314Packages.withings-sync
- markitdown-mcp
- python313Packages.outlines
- adscan
- python313Packages.crewai
- python314Packages.crewai
- python313Packages.vllm
- vllm
- python313Packages.kserve
- python313Packages.torchrl

  ✅ 58 packages built:

- mcp-server-time
- pqc-scanner
- mcp-server-fetch
- minimax-mcp
- minimax-coding-plan-mcp
- mcp-server-git
- lean-lsp-mcp
- agentsploit
- pentestgpt
- python313Packages.claude-agent-sdk
- python313Packages.llm-sandbox
- python313Packages.logfire
- python313Packages.logfire-api
- python313Packages.logfire-sdk
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.pqc-audit
- python313Packages.pydantic-ai-harness
- python313Packages.pydantic-ai-slim
- python313Packages.pydantic-graph
- python313Packages.dspy
- python313Packages.pywiim
- python313Packages.reptor
- litellm
- python313Packages.bacpypes3
- python314Packages.bacpypes3
- python314Packages.claude-agent-sdk
- python313Packages.mistralai
- oterm
- docling-serve
- python314Packages.docling-serve
- python314Packages.llm-sandbox
- python314Packages.logfire
- python314Packages.logfire-api
- python314Packages.logfire-sdk
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.dspy
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.pydantic-ai-harness
- python314Packages.pydantic-ai-slim
- python314Packages.pydantic-graph
- python314Packages.mistralai
- python314Packages.pywiim
- python314Packages.reptor
- reptor
- seagoat
- python313Packages.docling-mcp
- python314Packages.pytorch-bench
- python313Packages.codecarbon
- lasuite-docs
- python314Packages.codecarbon
- python313Packages.pytorch-bench
- open-webui
- python314Packages.docling-mcp
- python313Packages.docling-serve

---

python313Packages.garth
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built garth-0.8.0-py3-none-any.whl
Finished creating a wheel...
/build/garth-0.8.0/dist /build/garth-0.8.0
Unpacking to: unpacked/garth-0.8.0...OK
Repacking wheel as ./garth-0.8.0-py3-none-any.whl...OK
/build/garth-0.8.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for garth-0.8.0-py3-none-any.whl
  - logfire&lt;5.0,&gt;=2.11 not satisfied by version 5.5.0</pre>

python313Packages.openai-agents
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
