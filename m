From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoekt: 0-unstable-2026-03-25 -> 0-unstable-2026-12-11
Date: Fri, 06 Nov 2026 10:23:49 +0000
Message-ID: <506496.c6682635358@nixpkgs.nixlore.dev>
In-Reply-To: <506496@nixpkgs.nixlore.dev>
References: <506496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506496#issuecomment-6682635358
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106102349.dFfR8yA8z1J0BtGTob62xxvCgAoD2P3XlvvoV1wo3Bo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 506496`
Commit: [`4e4d1f1d6ab6cfa62aadb7fdd5ac6f80421ddc55`](https://github.com/NixOS/nixpkgs/commit/4e4d1f1d6ab6cfa62aadb7fdd5ac6f80421ddc55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e4d1f1d6ab6cfa62aadb7fdd5ac6f80421ddc55..pull/506496/head))
Merge: [`3cd943aec2ac0cbf7a1142d974b0a5210625913c`](https://github.com/NixOS/nixpkgs/commit/3cd943aec2ac0cbf7a1142d974b0a5210625913c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42192746475/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7z5diy33rh2hlf7fgyfg4v66fjp76fh1-zoekt-0-unstable-2026-11-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivckcqsn97zych9qnclc18b80q69drnc-zoekt-0-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zoekt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zoekt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zoekt
