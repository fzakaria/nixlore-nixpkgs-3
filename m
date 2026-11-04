From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keychain: 3.0.4 -> 3.0.11
Date: Wed, 04 Nov 2026 08:22:05 +0000
Message-ID: <568236.c6626155063@nixpkgs.nixlore.dev>
In-Reply-To: <568236@nixpkgs.nixlore.dev>
References: <568236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568236#issuecomment-6626155063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104082205.6TAoAhOP2d67fXLkpnWSwbww7zZUTbi12mhRLyTSqFc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568236`
Commit: [`45b0b9af7dc3d434d00cc414d0c408ca38e32072`](https://github.com/NixOS/nixpkgs/commit/45b0b9af7dc3d434d00cc414d0c408ca38e32072) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45b0b9af7dc3d434d00cc414d0c408ca38e32072..pull/568236/head))
Merge: [`1011ac22f2424f073eaa1efdcc24d87648ec7494`](https://github.com/NixOS/nixpkgs/commit/1011ac22f2424f073eaa1efdcc24d87648ec7494)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798172058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rsb8nz7z0lga7b150r2wmzcdl500d1vh-keychain-3.0.8-dist \
  /nix/store/0kff00lyjih6mb7l17zargxqrlkm887n-keychain-3.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnqcrrnynknibbl5vjngng8ljq26s11q-keychain-3.0.8 \
  /nix/store/sz9jcfzvakdyxaazkjxx3fn408p48jrv-keychain-3.0.8-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32d03f7dzxmx9k6q5fnnj45i57wkw67d-keychain-3.0.8-dist \
  /nix/store/40w5hf6pq46r0q3qnapdlmrgbfnq72i1-keychain-3.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keychain

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keychain

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- keychain
