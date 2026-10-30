From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: 2026.21 -> 2026.26
Date: Fri, 30 Oct 2026 15:48:26 +0000
Message-ID: <574243.c6526975390@nixpkgs.nixlore.dev>
In-Reply-To: <574243@nixpkgs.nixlore.dev>
References: <574243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574243#issuecomment-6526975390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030154826.0PBJIzIf4zWqc08_afLtyftZqQlSoNhOIQJiLIGNE9A@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574243`
Commit: [`ed45531af96f105651e5a3e2295a0960934e36bb`](https://github.com/NixOS/nixpkgs/commit/ed45531af96f105651e5a3e2295a0960934e36bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed45531af96f105651e5a3e2295a0960934e36bb..pull/574243/head))
Merge: [`2f09670ab26e3be223d394145492257d67565c29`](https://github.com/NixOS/nixpkgs/commit/2f09670ab26e3be223d394145492257d67565c29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41082974331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d2ca35slsycvgpznwqqm7zq6r9r60dv8-sourcegit-2026.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n079ap7d6waxcf1l74sdk30jq427scga-sourcegit-2026.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sourcegit
