From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lichess-bot: 2026.8.9.2 -> 2026.12.11.1
Date: Sat, 31 Oct 2026 20:20:18 +0000
Message-ID: <575725.c6548648669@nixpkgs.nixlore.dev>
In-Reply-To: <575725@nixpkgs.nixlore.dev>
References: <575725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575725#issuecomment-6548648669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031202018.be5vVY-sHLybwhKrzlm_dsNF650YEINzcbbZIew_F6o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575725`
Commit: [`45e5d69b87ae74ada6767559fdd2361d4e68f37d`](https://github.com/NixOS/nixpkgs/commit/45e5d69b87ae74ada6767559fdd2361d4e68f37d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45e5d69b87ae74ada6767559fdd2361d4e68f37d..pull/575725/head))
Merge: [`14edeb60be5ecf000e09c7772ec8ecccd5ada29a`](https://github.com/NixOS/nixpkgs/commit/14edeb60be5ecf000e09c7772ec8ecccd5ada29a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238024168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l95rnq6cx96k8p1ddnxrrplwql8wlawq-lichess-bot-2026.10.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v0fwqj7x91ynpzp5xd6ykrb2acyyixbx-lichess-bot-2026.10.29.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3a0fag8i7nw0n8amz6zpn3g8cwm5j5x-lichess-bot-2026.10.29.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lichess-bot
