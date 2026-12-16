From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchGoModules: Add GOPRIVATE impureEnv support
Date: Wed, 16 Dec 2026 07:16:49 +0000
Message-ID: <603089.c7762526840@nixpkgs.nixlore.dev>
In-Reply-To: <603089@nixpkgs.nixlore.dev>
References: <603089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603089#issuecomment-7762526840
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603089 --tests`
Commit: `956a7ccdb435d5b5fdce2255d8f6ad3198c73e9a`

---
### `x86_64-linux`

  ✅ 18 packages built:

- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchtorrent.http-link-rqbit-flattened
- tests.fetchtorrent.magnet-link-rqbit-flattened
- tests.go.goModules.deleteVendor
- tests.go.goModules.env
- tests.go.goModules.modPostBuild
- tests.go.goModules.modRoot
- tests.go.goModules.overrideModAttrs
- tests.go.goModules.patches
- tests.go.goModules.proxyVendor
- tests.go.goModules.proxyVendor-modRoot
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5_gvs
