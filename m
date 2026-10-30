From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empire-compiler: 2.0.2 -> 2.0.4
Date: Fri, 30 Oct 2026 15:56:21 +0000
Message-ID: <573558.c6527143351@nixpkgs.nixlore.dev>
In-Reply-To: <573558@nixpkgs.nixlore.dev>
References: <573558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573558#issuecomment-6527143351
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030155621.G4PSGMt6Prz5IejZHMeSx80CJTiB5yuvBmI5S2U4dss@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 573558`
Commit: [`acdde913c051bbb65a1618e8d6e058706df138ea`](https://github.com/NixOS/nixpkgs/commit/acdde913c051bbb65a1618e8d6e058706df138ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acdde913c051bbb65a1618e8d6e058706df138ea..pull/573558/head))
Merge: [`f1281a9bfa333f7f761e906e3229b93268d3557f`](https://github.com/NixOS/nixpkgs/commit/f1281a9bfa333f7f761e906e3229b93268d3557f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41083707870/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hym1g75fx4x32l8ckhhsddc81xf3yh2c-empire-compiler-2.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7v0yyh8j75l1ik528ms1rh078kgh9xyp-empire-compiler-2.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- empire-compiler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- empire-compiler

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- empire-compiler
