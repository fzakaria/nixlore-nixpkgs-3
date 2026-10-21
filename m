From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libabigail: 2.10 -> 3.1
Date: Wed, 21 Oct 2026 01:55:54 +0000
Message-ID: <571571.c6306089987@nixpkgs.nixlore.dev>
In-Reply-To: <571571@nixpkgs.nixlore.dev>
References: <571571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571571#issuecomment-6306089987
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021015554.V9iqyvH8wtn5Ut4tEWk23ibD-g_mYMFDnRU6r7Np2WI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571571`
Commit: [`5ddac5a6a44113ac26a67525babf0aaf2e9c2f48`](https://github.com/NixOS/nixpkgs/commit/5ddac5a6a44113ac26a67525babf0aaf2e9c2f48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ddac5a6a44113ac26a67525babf0aaf2e9c2f48..pull/571571/head))
Merge: [`be89e0cd3df1142738508e4dfddfe5f4c29158d5`](https://github.com/NixOS/nixpkgs/commit/be89e0cd3df1142738508e4dfddfe5f4c29158d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39528802498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bz989fz4bj811iwpw3h6b0xwbs934zs-pg-gvm-22.6.18 \
  /nix/store/9kif1ldvn7j62ax134d1yk9x6z7j503x-radcli-1.5.2 \
  /nix/store/sfbm18g80cadbbp68ix14yv21y65z1cv-pg-gvm-22.6.18 \
  /nix/store/kdvc6w94yxsgx6yhc0dy1frvlaz7pqfb-pg-gvm-22.6.18 \
  /nix/store/cd57cn1j90nn2qn29f7ji77y4apsddwy-libabigail-3.0-dev \
  /nix/store/h9wi51zkp7ls59kk7msvgkhxa19b5wa9-libabigail-3.0-bin \
  /nix/store/ryaqimhnlzi0cvhdmqcp3sl5s4ccpr6r-pg-gvm-22.6.18 \
  /nix/store/5gwdgw1mm9lph4z0lhmp5m6r8vblmzp0-pg-gvm-22.6.18 \
  /nix/store/j515jprmlcyj5fc3fw6sbhb8jl4ywsl8-gvm-libs-23.11.0 \
  /nix/store/gkk25w8l0l51s1l0zwcw2vrlvxm0ig8x-libabigail-3.0 \
  /nix/store/8wsbjd0sm3vznmg1cqqzx77bv877098l-pg-gvm-22.6.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xmgc07gpf43i8bkb6lr1hka9dh93i288-pg-gvm-22.6.18 \
  /nix/store/3p1qinsqh1056xdqj12m1brl897xibm3-pg-gvm-22.6.18 \
  /nix/store/aiym6zy83xy92vrxy0f32q63mf576ybn-pg-gvm-22.6.18 \
  /nix/store/ccfj8q301xvqwnampzm1j5yjffjqmh3b-libabigail-3.0 \
  /nix/store/qp4nws9ckkvf1qqa43mvg6q6s45q8jbf-gvm-libs-23.11.0 \
  /nix/store/dggnlgqjfwxnr90c12p0g2y0rfld1h0n-radcli-1.5.2 \
  /nix/store/7yr0l4lqqnmhia1lcshm9rgsj1xlsx93-pg-gvm-22.6.18 \
  /nix/store/932m973jfrd4d8dzki7yiraa66j3iins-libabigail-3.0-dev \
  /nix/store/ahgmfzda2cnaj0qvqkwbkk61s0iniml1-pg-gvm-22.6.18 \
  /nix/store/l92i19id5rzziayjrh0djh9w8d4bykxn-pg-gvm-22.6.18 \
  /nix/store/rrs5b6ca6ybhm916jmv14bs4li1k5vck-libabigail-3.0-bin
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- openvas-scanner

  :white_check_mark: 9 packages built:

- libabigail
- gvm-libs
- postgresql14Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- radcli
- postgresql17Packages.pg-gvm

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openvas-scanner

  :white_check_mark: 9 packages built:

- libabigail
- gvm-libs
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- radcli
- postgresql14Packages.pg-gvm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
