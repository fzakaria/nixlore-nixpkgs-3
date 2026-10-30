From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particle-cli: 3.45.0 -> 3.52.6
Date: Fri, 30 Oct 2026 19:25:38 +0000
Message-ID: <483307.c6531687860@nixpkgs.nixlore.dev>
In-Reply-To: <483307@nixpkgs.nixlore.dev>
References: <483307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483307#issuecomment-6531687860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030192538.lYchl4s0ijgzBJKMUYBLmD-QuncWT_AwCjEvKc5LUj0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 483307`
Commit: [`8cc3f86b537b82615fed78a59f5146bb2c706c75`](https://github.com/NixOS/nixpkgs/commit/8cc3f86b537b82615fed78a59f5146bb2c706c75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cc3f86b537b82615fed78a59f5146bb2c706c75..pull/483307/head))
Merge: [`1272dedacee01307ef2660b5254309f7d119a814`](https://github.com/NixOS/nixpkgs/commit/1272dedacee01307ef2660b5254309f7d119a814)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41114713690/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ry93gl81v8gjh1l3qhq0m97d96wgnp27-particle-cli-3.52.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlck27pzvagqqw75jgqfamy212gkk3p7-particle-cli-3.52.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- particle-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- particle-cli
