From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-platform-tools_157: 1.57 -> 1.59
Date: Fri, 30 Oct 2026 13:47:28 +0000
Message-ID: <577719.c6524360917@nixpkgs.nixlore.dev>
In-Reply-To: <577719@nixpkgs.nixlore.dev>
References: <577719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577719#issuecomment-6524360917
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030134728.o6rliWXiBlXx29HYtv5uJu8VS8ZvumUMZY962Plh7Rk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577719`
Commit: [`fbe82ad13189d0685005bac66057472079b2ce5a`](https://github.com/NixOS/nixpkgs/commit/fbe82ad13189d0685005bac66057472079b2ce5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbe82ad13189d0685005bac66057472079b2ce5a..pull/577719/head))
Merge: [`cfb150e0f8dcd6d640c07f42f1299704250fd5a7`](https://github.com/NixOS/nixpkgs/commit/cfb150e0f8dcd6d640c07f42f1299704250fd5a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41065316541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28a4pfxn4kikm3l0jl0sjm66gbm0abpy-solana-platform-tools-1.58
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8m2jp3dn9g1c77cyvcrip7kkdhcp0pb-solana-platform-tools-1.58
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsyrmaa52v6693mh6nmamjgf7xzan1j6-solana-platform-tools-1.58
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- solana-platform-tools (solana-platform-tools_157)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- solana-platform-tools (solana-platform-tools_157)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- solana-platform-tools (solana-platform-tools_157)
