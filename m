From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inngest: 1.45.1 -> 1.60.0
Date: Sat, 31 Oct 2026 06:00:32 +0000
Message-ID: <575488.c6539839601@nixpkgs.nixlore.dev>
In-Reply-To: <575488@nixpkgs.nixlore.dev>
References: <575488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575488#issuecomment-6539839601
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031060032.AZwRAb2Qk_cT6bFJxJna8NCVWZpMQeeHCLIccJxtNqI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575488`
Commit: [`082e2bb8aae96a398922681655e5f0873f6afa90`](https://github.com/NixOS/nixpkgs/commit/082e2bb8aae96a398922681655e5f0873f6afa90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/082e2bb8aae96a398922681655e5f0873f6afa90..pull/575488/head))
Merge: [`6bdca84c87c19955a4cc97db566c0f8fece82e92`](https://github.com/NixOS/nixpkgs/commit/6bdca84c87c19955a4cc97db566c0f8fece82e92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41173700210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7aj3sv4y4hjcnim2xcckm3phvmlvqqm-inngest-1.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kd3vpjn8ib0krzhv47pi9rmh8n05jx9z-inngest-1.49.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inngest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inngest

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- inngest
