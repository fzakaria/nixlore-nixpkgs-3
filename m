From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchard: 0.56.1 -> 0.59.0
Date: Fri, 20 Nov 2026 23:09:55 +0000
Message-ID: <590272.c7052861174@nixpkgs.nixlore.dev>
In-Reply-To: <590272@nixpkgs.nixlore.dev>
References: <590272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590272#issuecomment-7052861174
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120230955.vfLLw7C862ne0ZlIywWcpZmDHH1O-1NKFsxpIXgfGi4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590272`
Commit: [`30657acc02e6da2b5b7f3842183b9faba949e8b0`](https://github.com/NixOS/nixpkgs/commit/30657acc02e6da2b5b7f3842183b9faba949e8b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30657acc02e6da2b5b7f3842183b9faba949e8b0..pull/590272/head))
Merge: [`7b4283f571e819ecf503a10fbae690fe85362ed3`](https://github.com/NixOS/nixpkgs/commit/7b4283f571e819ecf503a10fbae690fe85362ed3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44832592551/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r89p1p59g1b13ma1dahh82ncmvnzybiz-orchard-0.58.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhkj03hc7ci2f6wzx9dvivj0700yni41-orchard-0.58.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4s0yk9c0y1wkahsc945c8vb4ydqqfzwc-orchard-0.58.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- orchard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- orchard

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- orchard
