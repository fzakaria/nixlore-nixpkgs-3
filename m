From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfrida-core: 17.26.2 -> 17.32.1
Date: Fri, 20 Nov 2026 21:18:25 +0000
Message-ID: <590734.c7050860998@nixpkgs.nixlore.dev>
In-Reply-To: <590734@nixpkgs.nixlore.dev>
References: <590734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590734#issuecomment-7050860998
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120211825.O59pZpgVlc4oyfpSjibVT12jHmf0lUrPqc5l1HS4ptY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590734`
Commit: [`14ef2686a83510bbea9c518e00120de9ff4e7885`](https://github.com/NixOS/nixpkgs/commit/14ef2686a83510bbea9c518e00120de9ff4e7885) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14ef2686a83510bbea9c518e00120de9ff4e7885..pull/590734/head))
Merge: [`2a95360fdeb0e284da443b1cbcf47e375f253261`](https://github.com/NixOS/nixpkgs/commit/2a95360fdeb0e284da443b1cbcf47e375f253261)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817845230/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nk6282yndrvbcn7w0yf1dis2y7bvbyam-libfrida-core-17.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfn17y9qcxsz4r6qf415n6a71rzmwcwb-libfrida-core-17.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwrbf0fhpdl0ysdqfcdikyajxhpysvsv-libfrida-core-17.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libfrida-core

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libfrida-core

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libfrida-core
