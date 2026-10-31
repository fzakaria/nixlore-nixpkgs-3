From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoekt: 0-unstable-2026-03-25 -> 0-unstable-2026-12-11
Date: Sat, 31 Oct 2026 08:14:04 +0000
Message-ID: <506496.c6541023901@nixpkgs.nixlore.dev>
In-Reply-To: <506496@nixpkgs.nixlore.dev>
References: <506496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506496#issuecomment-6541023901
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031081404.cactc1GLljFacd8T7GPPCojG1K1XYIv21Kd3O-xw_WE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 506496`
Commit: [`20f8bb8e131db099a8eb9c6f30b749094ec8ffdb`](https://github.com/NixOS/nixpkgs/commit/20f8bb8e131db099a8eb9c6f30b749094ec8ffdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20f8bb8e131db099a8eb9c6f30b749094ec8ffdb..pull/506496/head))
Merge: [`e4117adf6a0d0024e8429ef10210a255cbb1e163`](https://github.com/NixOS/nixpkgs/commit/e4117adf6a0d0024e8429ef10210a255cbb1e163)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41182143147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7h8hs1i5r84cjfsl0n3r064in62inal5-zoekt-0-unstable-2026-10-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbk1accngjy0kbb4x5l9alj5mf07rb86-zoekt-0-unstable-2026-10-23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zoekt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zoekt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zoekt
