From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: 0.17.0 -> 0.21.0
Date: Sun, 25 Oct 2026 01:58:04 +0000
Message-ID: <576169.c6392201819@nixpkgs.nixlore.dev>
In-Reply-To: <576169@nixpkgs.nixlore.dev>
References: <576169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576169#issuecomment-6392201819
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025015804.wTOkgA1x1ZPo7ZM1cZVZMqioRp_s5bOqnaitKLjMK4E@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576169`
Commit: [`b7579666b4c17336cd6b9037ee4243534d2e57d5`](https://github.com/NixOS/nixpkgs/commit/b7579666b4c17336cd6b9037ee4243534d2e57d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7579666b4c17336cd6b9037ee4243534d2e57d5..pull/576169/head))
Merge: [`1277960dc3bc6b9373ce3d61dfae272207abecd4`](https://github.com/NixOS/nixpkgs/commit/1277960dc3bc6b9373ce3d61dfae272207abecd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152001647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/18dv80jhsqicy6pqm8vr9glbcgspw551-opkssh-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ij632l3apd06l2k3jrxhlrrwaf4npsy2-opkssh-0.19.0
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
