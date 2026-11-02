From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: 0.17.0 -> 0.21.0
Date: Mon, 02 Nov 2026 09:51:25 +0000
Message-ID: <576169.c6574108784@nixpkgs.nixlore.dev>
In-Reply-To: <576169@nixpkgs.nixlore.dev>
References: <576169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576169#issuecomment-6574108784
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102095125._F_CXMNpPWkS4AIEpqLGnR_1MmoHxb_qzinm-ixC0P4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576169`
Commit: [`3e641277a310adf8bd26b6c3e4b7b05650e139e5`](https://github.com/NixOS/nixpkgs/commit/3e641277a310adf8bd26b6c3e4b7b05650e139e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e641277a310adf8bd26b6c3e4b7b05650e139e5..pull/576169/head))
Merge: [`6780f040bd623550b074c97f494dc148d1a0fdc6`](https://github.com/NixOS/nixpkgs/commit/6780f040bd623550b074c97f494dc148d1a0fdc6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423086019/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5b19782vjh05spg0n5w94mn61j1nm6bf-opkssh-0.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjbhzn796dpih3435vznljlgji128kna-opkssh-0.19.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opkssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opkssh

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opkssh
