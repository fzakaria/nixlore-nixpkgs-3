From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-atlas: 0.16.4 -> 0.17.4
Date: Sun, 29 Nov 2026 06:47:26 +0000
Message-ID: <594814.c7252070277@nixpkgs.nixlore.dev>
In-Reply-To: <594814@nixpkgs.nixlore.dev>
References: <594814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594814#issuecomment-7252070277
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129064726.vrgY7Qh-ayCbnYZHsG0t3z47mg4xoMVTpzjUFsHFyGY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594814`
Commit: [`b1d20dfbcca29b5ec26218eca06308af066b92c4`](https://github.com/NixOS/nixpkgs/commit/b1d20dfbcca29b5ec26218eca06308af066b92c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1d20dfbcca29b5ec26218eca06308af066b92c4..pull/594814/head))
Merge: [`9992e096c56c59f208a61ee2a5743bea1972d915`](https://github.com/NixOS/nixpkgs/commit/9992e096c56c59f208a61ee2a5743bea1972d915)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46233621121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bd2n1scak774hfvqkg45vl094cyg3pi-atlas-0.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b2ncgkmpi65rnfii3nvy9rszpcpda1wk-atlas-0.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnljlns65gacd0vwv1kncngkpkb8fikb-atlas-0.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nim-atlas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nim-atlas

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nim-atlas
