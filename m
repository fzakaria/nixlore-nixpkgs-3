From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmoncfg: 1.22.1 -> 1.31.0
Date: Fri, 30 Oct 2026 11:02:11 +0000
Message-ID: <563086.c6521088993@nixpkgs.nixlore.dev>
In-Reply-To: <563086@nixpkgs.nixlore.dev>
References: <563086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563086#issuecomment-6521088993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030110211.T7TzifZXiS17Jty7NkKFqHs6VtOMMGeyqeqRADL6l4s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563086`
Commit: [`2663547f5db412a8fdeb1a6af74f73d78b77a60f`](https://github.com/NixOS/nixpkgs/commit/2663547f5db412a8fdeb1a6af74f73d78b77a60f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2663547f5db412a8fdeb1a6af74f73d78b77a60f..pull/563086/head))
Merge: [`08d51b6691128800051a8e0a0298f3a7958916ca`](https://github.com/NixOS/nixpkgs/commit/08d51b6691128800051a8e0a0298f3a7958916ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41041370473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w39p3ddzg6cj66kfh3xnb456bf8wi3rn-hyprmoncfg-1.25.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ak4cy2irn4avk9rvsd5pbnq83xij7slj-hyprmoncfg-1.25.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprmoncfg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprmoncfg
