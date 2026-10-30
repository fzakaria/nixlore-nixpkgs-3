From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-platform-tools_154: 1.54 -> 1.59
Date: Fri, 30 Oct 2026 13:38:53 +0000
Message-ID: <577722.c6524188411@nixpkgs.nixlore.dev>
In-Reply-To: <577722@nixpkgs.nixlore.dev>
References: <577722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577722#issuecomment-6524188411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030133853.sCFQx1ABXUqQeei3klDQmHONFtzsxbWH8MciFxl74Mw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577722`
Commit: [`be3153d9aac5cdd56f513dbc19e20c14fcea91ae`](https://github.com/NixOS/nixpkgs/commit/be3153d9aac5cdd56f513dbc19e20c14fcea91ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be3153d9aac5cdd56f513dbc19e20c14fcea91ae..pull/577722/head))
Merge: [`6bc7db394355e6bd1a8088ec8d9da65d95b100c9`](https://github.com/NixOS/nixpkgs/commit/6bc7db394355e6bd1a8088ec8d9da65d95b100c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41064204713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28a4pfxn4kikm3l0jl0sjm66gbm0abpy-solana-platform-tools-1.58
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7d8yiajdzdvaiancdk18r22x3by0r4f9-solana-platform-tools-1.58
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/708s2qwi3434by8a8l128k74iixqhc9d-solana-platform-tools-1.58
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- solana-platform-tools_154

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- solana-platform-tools_154

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- solana-platform-tools_154
