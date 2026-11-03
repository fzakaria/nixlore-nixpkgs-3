From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura-cli: 2.50.0 -> 2.51.10
Date: Tue, 03 Nov 2026 07:37:48 +0000
Message-ID: <581899.c6598079447@nixpkgs.nixlore.dev>
In-Reply-To: <581899@nixpkgs.nixlore.dev>
References: <581899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581899#issuecomment-6598079447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103073748.d5l7cHEOmIMc_8IpwXtGprEPAfvDY_eOHoquYHpJ5rk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581899`
Commit: [`b72c5730360350eb1cb4bf47f775703c0cadee73`](https://github.com/NixOS/nixpkgs/commit/b72c5730360350eb1cb4bf47f775703c0cadee73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b72c5730360350eb1cb4bf47f775703c0cadee73..pull/581899/head))
Merge: [`0fda83226ace98867985ec0d8e56da30e31b0974`](https://github.com/NixOS/nixpkgs/commit/0fda83226ace98867985ec0d8e56da30e31b0974)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41595965264/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zg04iqi5sm7syg4zmqbyl8l8jgifrr3r-hasura-2.51.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4wmjrxayr1mdjbnmhhva7lqqjymhvdk2-hasura-2.51.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rrahazx72zcp3lpyd8fiksa2lx732ls-hasura-2.51.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hasura-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hasura-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hasura-cli
