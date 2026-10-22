From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmoncfg: 1.22.1 -> 1.31.0
Date: Thu, 22 Oct 2026 17:57:17 +0000
Message-ID: <563086.c6347581182@nixpkgs.nixlore.dev>
In-Reply-To: <563086@nixpkgs.nixlore.dev>
References: <563086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563086#issuecomment-6347581182
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022175717.IlFbbtTwlnWh3J8JMiJowO28uUUlScloZEd4L6MnCQ4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563086`
Commit: [`3f74379755372337044ba88241e761e385696b45`](https://github.com/NixOS/nixpkgs/commit/3f74379755372337044ba88241e761e385696b45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f74379755372337044ba88241e761e385696b45..pull/563086/head))
Merge: [`c5176db3622b13b1dbf7103056ba4fb2135a877a`](https://github.com/NixOS/nixpkgs/commit/c5176db3622b13b1dbf7103056ba4fb2135a877a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39826054044/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jq1mmj12cb7bkal49kzx3i42yk0rbj9y-hyprmoncfg-1.18.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7s8s1n35rqpkfhdffar29p60mxjsr1a1-hyprmoncfg-1.18.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprmoncfg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprmoncfg

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
