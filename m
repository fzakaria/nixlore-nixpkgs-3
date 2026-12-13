From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 3.5.1 -> 3.6.1
Date: Sun, 13 Dec 2026 19:08:22 +0000
Message-ID: <601443.c7678464305@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443#issuecomment-7678464305
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213190822.ovwtXreVwi-9iYWXKXwpFgPV_1DplbOtbGgII4UiGqw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601443`
Commit: `925970ccae0b8d8a9a8ad8182fb5b837cdf64de8`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- paperless-ngx

  ✅ 69 packages built:

- langgraph-cli
- python313Packages.lancedb
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-openai
- python313Packages.langchain-mongodb
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-cli
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.databricks-sdk
- crewai
- mlflow-server
- python313Packages.langchain-classic
- python313Packages.sqlite-vec
- python313Packages.tantivy
- python313Packages.whoosh-compat
- python313Packages.langchain-aws
- python313Packages.mlflow
- headroom
- python314Packages.lancedb
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python313Packages.nemo-relay
- python314Packages.databricks-sdk
- python313Packages.mmengine
- python313Packages.crewai
- python314Packages.nemo-relay
- python314Packages.tantivy
- python314Packages.whoosh-compat
- sqlite-vec
- python313Packages.mmcv
- python314Packages.sqlite-vec
- python314Packages.mmcv
- python313Packages.sagemaker-mlflow
- python314Packages.mmengine
- frigate
- python313Packages.daft
- python314Packages.daft
- python314Packages.crewai
- python314Packages.sagemaker-mlflow
- open-webui

---

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/sq_AL/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/src/locale/mk_MK/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-3.6.0...OK
Repacking wheel as ./paperless_ngx-3.6.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-3.6.0-py3-none-any.whl
  - turbohtml~=1.16.0 not satisfied by version 1.17.0</pre>
