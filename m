From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graph-tool: 3.9 -> 4.6
Date: Fri, 25 Dec 2026 07:19:44 +0000
Message-ID: <599838.c8059529359@nixpkgs.nixlore.dev>
In-Reply-To: <599838@nixpkgs.nixlore.dev>
References: <599838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599838#issuecomment-8059529359
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of `sage` and `sageWithDoc` already fails on `master`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599838`
Commit: `92b269d919ce4da722fadc85e3cfeda1a1223b90`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- sage
- sageWithDoc

  ✅ 10 packages built:

- nauty
- normaliz
- giac
- giac-with-xcas
- python314Packages.graph-tool
- polymake
- python315Packages.graph-tool
- scipopt-gcg
- macaulay2
- vimPlugins.macaulay2
