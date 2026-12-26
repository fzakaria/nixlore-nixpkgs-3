From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-prebuilt: 1.1.3 -> 1.2.0
Date: Sat, 26 Dec 2026 20:52:01 +0000
Message-ID: <606831.c8102998695@nixpkgs.nixlore.dev>
In-Reply-To: <606831@nixpkgs.nixlore.dev>
References: <606831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606831#issuecomment-8102998695
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606831 --checkout commit`
Commit: `48c6859c3f4cd976949d037026deee4bac1d4547`

---
### `aarch64-darwin`

  ❌ 25 packages failed to build:

- langgraph-cli (python314Packages.langgraph-cli)
- python314Packages.langchain
- python314Packages.databricks-sdk
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.langchain-deepseek
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mlflow
- mlflow-server
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 1 package built:

- python314Packages.langgraph-prebuilt

---

python314Packages.langgraph
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langgraph-1.2.24-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-98814-158487184/source/libs/langgraph/dist /nix/var/nix/builds/nix-98814-158487184/source/libs/langgraph
Unpacking to: unpacked/langgraph-1.2.24...OK
Repacking wheel as ./langgraph-1.2.24-py3-none-any.whl...OK
/nix/var/nix/builds/nix-98814-158487184/source/libs/langgraph
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langgraph-1.2.24-py3-none-any.whl
  - langgraph-prebuilt&lt;1.2.0,&gt;=1.1.3 not satisfied by version 1.2.0</pre>
