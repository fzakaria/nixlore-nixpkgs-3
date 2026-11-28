From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.7.10 -> 0.7.12
Date: Sat, 28 Nov 2026 03:18:23 +0000
Message-ID: <594422.c7232965921@nixpkgs.nixlore.dev>
In-Reply-To: <594422@nixpkgs.nixlore.dev>
References: <594422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594422#issuecomment-7232965921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128031823.qCE23EBxitPLNXdoQXCAadBeeEc9iXCSsxC-9lWUdYY@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594422`
Commit: [`1b6ac62227d2e6542611afd182367f32f7b82617`](https://github.com/NixOS/nixpkgs/commit/1b6ac62227d2e6542611afd182367f32f7b82617) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b6ac62227d2e6542611afd182367f32f7b82617..pull/594422/head))
Merge: [`7dc7a4feb529cc1dee12447cd79561ef8ab978ce`](https://github.com/NixOS/nixpkgs/commit/7dc7a4feb529cc1dee12447cd79561ef8ab978ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46098837594/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hs2al86jm2xrd49i4928zs0mq8g3pjjk-dioxus-cli-0.7.11 \
  /nix/store/a0wjfh57vm484jddkyjnzw0i6p4cjm08-kopuz-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m18p8d96sfp21qy4ic2v4zncnymlpvsk-dioxus-cli-0.7.11 \
  /nix/store/9wap9ih96wcdgnpgzn8pqs6la3pk496h-kopuz-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zqamwvj990gdpqlk2smarh83qrbcf2fi-dioxus-cli-0.7.11
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dioxus-cli
- kopuz

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dioxus-cli
- kopuz

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kopuz

  :white_check_mark: 1 package built:

- dioxus-cli
