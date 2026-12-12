From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Sat, 12 Dec 2026 11:29:16 +0000
Message-ID: <598884.c7650758048@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#issuecomment-7650758048
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212112916.HYZoonmQWv-xqVP8afKT1a9ZyglWWt86aHlijTJ881Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598884`
Commit: [`fcfccc9d7995adb1c961e6faf7ce716c5f2144e0`](https://github.com/NixOS/nixpkgs/commit/fcfccc9d7995adb1c961e6faf7ce716c5f2144e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcfccc9d7995adb1c961e6faf7ce716c5f2144e0..pull/598884/head))
Merge: [`42c69fa8319e84519a000e14c36ea1c3e1d51914`](https://github.com/NixOS/nixpkgs/commit/42c69fa8319e84519a000e14c36ea1c3e1d51914)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48949945846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bv2x183gh47xzlfdkc57ih4cfb5ar6aq-cc-switch-cli-5.11.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3a9skllj18pdb51a6x5vx40c9hhzyw3f-cc-switch-cli-5.11.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yq6piiyhdbzcxgx1m60x8g3rxwiak229-cc-switch-cli-5.11.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cc-switch-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cc-switch-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cc-switch-cli
