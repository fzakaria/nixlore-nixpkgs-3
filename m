From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Tue, 08 Dec 2026 00:06:06 +0000
Message-ID: <598884.c7500252936@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#issuecomment-7500252936
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208000606.35O2Dk5XLkKO-QsU4TITEOCmgHWAU70uyRtIpDLIt2U@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 598884`
Commit: [`9b8f11659b2ee45f353f8bc9036f9c128fd914f1`](https://github.com/NixOS/nixpkgs/commit/9b8f11659b2ee45f353f8bc9036f9c128fd914f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b8f11659b2ee45f353f8bc9036f9c128fd914f1..pull/598884/head))
Merge: [`2caa7652befc179d73a5cd9a9c70ac258f5c5dcd`](https://github.com/NixOS/nixpkgs/commit/2caa7652befc179d73a5cd9a9c70ac258f5c5dcd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47943596612/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y5svi795kl4cc21s0vrcdp6v3g78w0l0-cc-switch-cli-5.11.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j22w6j7x94ij0s7kmz2lajn5nw0m7lj-cc-switch-cli-5.11.4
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

  :x: 1 package failed to build:

- cc-switch-cli
