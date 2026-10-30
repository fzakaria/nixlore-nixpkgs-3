From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sitespeed-io: 42.6.0 -> 44.11.0
Date: Fri, 30 Oct 2026 10:24:12 +0000
Message-ID: <565633.c6520438381@nixpkgs.nixlore.dev>
In-Reply-To: <565633@nixpkgs.nixlore.dev>
References: <565633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565633#issuecomment-6520438381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030102412.okd4MqmLr2oZyMPJdPYOKpnXd7vQuUvd52OyBfft3Sk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 565633`
Commit: [`913ed5ec370b2f0e94e49e28633010e1f5459728`](https://github.com/NixOS/nixpkgs/commit/913ed5ec370b2f0e94e49e28633010e1f5459728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/913ed5ec370b2f0e94e49e28633010e1f5459728..pull/565633/head))
Merge: [`4cceaffcb582e63275d44b159922a642665a97ab`](https://github.com/NixOS/nixpkgs/commit/4cceaffcb582e63275d44b159922a642665a97ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41040085801/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/baac63axjbas5l4nw8h8rc4bqjg42949-sitespeed-io-42.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fa760mx6q4rkbwbyqbzz5xhf6dzxpqjp-sitespeed-io-42.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sitespeed-io

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sitespeed-io
