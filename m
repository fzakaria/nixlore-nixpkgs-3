From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-openai: disable test that expects httpx type
Date: Sun, 27 Dec 2026 17:50:05 +0000
Message-ID: <608142.c8126655207@nixpkgs.nixlore.dev>
In-Reply-To: <608142@nixpkgs.nixlore.dev>
References: <608142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608142#issuecomment-8126655207
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608142 --checkout commit`
Commit: `066deb5a39b20fb1dd16cc1a0bfe225a20ebdda1`

---
### `aarch64-darwin`

  ❌ 6 packages failed to build:

- mlflow-server
- python314Packages.mlflow
- python314Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 13 packages built:

- python314Packages.langchain-aws
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.databricks-sdk
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
