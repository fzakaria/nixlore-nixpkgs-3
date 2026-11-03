From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplv1: 1.5.0 -> 1.5.3
Date: Tue, 03 Nov 2026 05:53:10 +0000
Message-ID: <580979.c6596545394@nixpkgs.nixlore.dev>
In-Reply-To: <580979@nixpkgs.nixlore.dev>
References: <580979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580979#issuecomment-6596545394
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103055310.IDuqxLpHpFMv5fkT9bw6G5nRBPdxp43jEhnAQFG9GFM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580979`
Commit: [`c1dc2352dcb4e005b6e2f2ba970086fb6d7e9326`](https://github.com/NixOS/nixpkgs/commit/c1dc2352dcb4e005b6e2f2ba970086fb6d7e9326) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1dc2352dcb4e005b6e2f2ba970086fb6d7e9326..pull/580979/head))
Merge: [`5a7d5d7765642a3573bdb47b204051431643cb92`](https://github.com/NixOS/nixpkgs/commit/5a7d5d7765642a3573bdb47b204051431643cb92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41586244458/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxrcq1nvki7llvlgl3a0igysmbw3rvyp-samplv1-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9rmg00psl5wpkvgz0ndx6c2qxpcffm2-samplv1-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- samplv1

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- samplv1
