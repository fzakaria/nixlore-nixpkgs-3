From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rexi: 1.2.1-unstable-2026-06-23 -> 1.3.0
Date: Fri, 20 Nov 2026 21:14:06 +0000
Message-ID: <590736.c7050774329@nixpkgs.nixlore.dev>
In-Reply-To: <590736@nixpkgs.nixlore.dev>
References: <590736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590736#issuecomment-7050774329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120211406.IRF1LbnBO7ttABwkTGciT3AlAG3y1Gtete8tX1q4s20@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590736`
Commit: [`f65430697b38cf83ac6d18540108a43ef113f41e`](https://github.com/NixOS/nixpkgs/commit/f65430697b38cf83ac6d18540108a43ef113f41e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f65430697b38cf83ac6d18540108a43ef113f41e..pull/590736/head))
Merge: [`75bb05871383451d8a46cc92d5c049859cee389a`](https://github.com/NixOS/nixpkgs/commit/75bb05871383451d8a46cc92d5c049859cee389a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817746130/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwrd5glimv7z1qd0ddnwk4m9wlz78484-rexi-1.2.1 \
  /nix/store/lxp68lphxbdn4wah8dwha4cqfvaja19n-rexi-1.2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8fpjjsyj4bj0j1laz5bd7mi87an0g32p-rexi-1.2.1-dist \
  /nix/store/vfxip604b5y05zkcm1cv3g2i0bg2jvym-rexi-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h5zdi29vdng454y5k8cg207x493r2mnf-rexi-1.2.1-dist \
  /nix/store/q4r4xbsmjx0yiydmblp3v6yv3wkv1j33-rexi-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rexi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rexi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rexi
