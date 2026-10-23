From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.formulae: 0.6.2 -> 0.12.0
Date: Fri, 23 Oct 2026 08:17:20 +0000
Message-ID: <555794.c6360606872@nixpkgs.nixlore.dev>
In-Reply-To: <555794@nixpkgs.nixlore.dev>
References: <555794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555794#issuecomment-6360606872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023081720.c7_qH__gn5DkLSc-kTlB8ciXK7EOUhOhetlW2GrYCSY@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555794`
Commit: [`9fa86dd32f4df5ce891a271b49298e7961ee34e4`](https://github.com/NixOS/nixpkgs/commit/9fa86dd32f4df5ce891a271b49298e7961ee34e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fa86dd32f4df5ce891a271b49298e7961ee34e4..pull/555794/head))
Merge: [`6d04ff43c43e154a5dc0bfd84e4b8dc7226e287c`](https://github.com/NixOS/nixpkgs/commit/6d04ff43c43e154a5dc0bfd84e4b8dc7226e287c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39913533610/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wr3i2iyb088ka8iv44k9p6rn8cizsdbc-python3.13-formulae-0.9.0-dist \
  /nix/store/bfyq7jkqnlf3q4lxh9ym4y2i706j6lzk-python3.14-formulae-0.9.0-dist \
  /nix/store/xxkl5xhyz002a1das1b2l7caxixz7v7q-python3.13-formulae-0.9.0 \
  /nix/store/1c8wl714qlj3xfl1pvsy28dx1rqa97hg-python3.14-formulae-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6lvlwmjk36wqhqyq7y254z9l0ghbv4q-python3.14-formulae-0.9.0 \
  /nix/store/66xng072k85fid2jddh6vqlpiwyhcjiw-python3.14-formulae-0.9.0-dist \
  /nix/store/hv07mdlxgnvr45kr7ja3ylr25i8nr678-python3.13-formulae-0.9.0 \
  /nix/store/mw3dahpwxg7b90wy4gcrka39jbymzq6j-python3.13-formulae-0.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zl1l0nzjb03h788rhqyfmzavdpl8gfmm-python3.14-formulae-0.9.0 \
  /nix/store/j65f66n6fp5d1qj8ywvby8a28fgv6c7x-python3.14-formulae-0.9.0-dist \
  /nix/store/y5gs38iq9qgai5zlh3m4fl0vqzjf4i4n-python3.13-formulae-0.9.0-dist \
  /nix/store/z9744h5aqbg3m02ka1gzxmzznbjf6dhm-python3.13-formulae-0.9.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.bambi

  :white_check_mark: 2 packages built:

- python314Packages.formulae
- python313Packages.formulae

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.bambi

  :white_check_mark: 2 packages built:

- python314Packages.formulae
- python313Packages.formulae

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.formulae
- python314Packages.formulae
