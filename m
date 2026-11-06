From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.betterthantomorrow.calva: 2.0.601 -> 2.0.614
Date: Fri, 06 Nov 2026 03:15:52 +0000
Message-ID: <583044.c6675891272@nixpkgs.nixlore.dev>
In-Reply-To: <583044@nixpkgs.nixlore.dev>
References: <583044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583044#issuecomment-6675891272
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106031552.Q3_isxKlMjnZW7eAGzm3Y90YO5LEQD_oxnS9MAyGR_I@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583044`
Commit: [`c27b00613816c641e70f5f4b6d34edc59d4afeca`](https://github.com/NixOS/nixpkgs/commit/c27b00613816c641e70f5f4b6d34edc59d4afeca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c27b00613816c641e70f5f4b6d34edc59d4afeca..pull/583044/head))
Merge: [`d591290ac998c5cd81704e1d6dda9865a25c06e8`](https://github.com/NixOS/nixpkgs/commit/d591290ac998c5cd81704e1d6dda9865a25c06e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154995636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h92xrc3vcglxlvrmz4ihpg3bamn531rd-vscode-extension-betterthantomorrow-calva-2.0.609
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6d245bh3zpviwiwgbp6w8gzn2zakyxng-vscode-extension-betterthantomorrow-calva-2.0.609
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynipwac52jd977ssh5sk46iaqff0kczp-vscode-extension-betterthantomorrow-calva-2.0.609
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.betterthantomorrow.calva

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.betterthantomorrow.calva

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.betterthantomorrow.calva
