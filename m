From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prow: 0-unstable-2026-08-08 -> 0-unstable-2026-12-23
Date: Sat, 31 Oct 2026 06:29:59 +0000
Message-ID: <553526.c6540100644@nixpkgs.nixlore.dev>
In-Reply-To: <553526@nixpkgs.nixlore.dev>
References: <553526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553526#issuecomment-6540100644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031062959.CngQbpWaxeNP5EjbQAAukwa9W_eZurVQ3SgsJSd7uDI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553526 --eval local`
Commit: [`cfd39cd883f58232aa3d36adeb29ea0cd7734283`](https://github.com/NixOS/nixpkgs/commit/cfd39cd883f58232aa3d36adeb29ea0cd7734283) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfd39cd883f58232aa3d36adeb29ea0cd7734283..pull/553526/head))
Merge: [`90ea624d313cd701726922d2e6b6cd922781973b`](https://github.com/NixOS/nixpkgs/commit/90ea624d313cd701726922d2e6b6cd922781973b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41174996967/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7ca8hc9biqyardqhja3xkh22v89d88h-prow-0-unstable-2026-10-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4hlxky2wqa2f1cq8liz42ig6y2ps4za-prow-0-unstable-2026-10-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgir277ma4330hfxkf8mlvcrhw0lm563-prow-0-unstable-2026-10-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prow

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prow
