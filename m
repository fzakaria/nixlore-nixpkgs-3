From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coloraide: 8.14 -> 8.17.2
Date: Mon, 16 Nov 2026 23:08:33 +0000
Message-ID: <588885.c6932128200@nixpkgs.nixlore.dev>
In-Reply-To: <588885@nixpkgs.nixlore.dev>
References: <588885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588885#issuecomment-6932128200
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116230833.683RTxiO_0_krOBXNy85xfTzwGmhRYBSSxyf0uxKE4M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588885`
Commit: [`1da7ef667c86e58595c3cff81e159bdbbdd99157`](https://github.com/NixOS/nixpkgs/commit/1da7ef667c86e58595c3cff81e159bdbbdd99157) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1da7ef667c86e58595c3cff81e159bdbbdd99157..pull/588885/head))
Merge: [`3c4d3dd2a2f842535408beda41c7a1b08b10d52c`](https://github.com/NixOS/nixpkgs/commit/3c4d3dd2a2f842535408beda41c7a1b08b10d52c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43974004065/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/avghb6kkx4acizfzs4csagzc5yx12lld-python3.14-coloraide-8.16-dist \
  /nix/store/h6sggl4svh3virn62fb29rx4c92lyk1s-python3.14-coloraide-8.16 \
  /nix/store/k3achwzv7npwh7nxbz5n4x50yxyaahfh-python3.14-rich-tables-0.10.0-dist \
  /nix/store/mv40yi8vglm9y33v4rag423x3w820ic4-python3.13-beetcamp-0.24.3-dist \
  /nix/store/awhg3dy4qpg648812359wn1f00lkv7cf-python3.14-beetcamp-0.24.3 \
  /nix/store/drcsl0yz3y2hbas2hhldvbvbsbhyvcxf-python3.14-rich-tables-0.10.0 \
  /nix/store/8pah0zzm2mlklrn030qzp1q8lg8g6lfj-python3.13-coloraide-8.16-dist \
  /nix/store/z42i08d7iik1m2cc5f8gvjpxf1ihgprn-python3.13-rich-tables-0.10.0-dist \
  /nix/store/79rlb7ipggl29fa1p80xwrl7nj7k541b-python3.13-beetcamp-0.24.3 \
  /nix/store/av51q4b4pdrbximqsick2ynpsl75cdzh-python3.14-beetcamp-0.24.3-dist \
  /nix/store/yvc23xjg7dd0583ykz009c8akv391z1l-python3.13-coloraide-8.16 \
  /nix/store/66xg01nxc3a3lnx1hx693n7inqn9bvqi-python3.13-rich-tables-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5hvhvn01qbak6x8v54dwcm845va65gxc-python3.14-beetcamp-0.24.3-dist \
  /nix/store/fd60vkhd8q4ljghf49q60rxj5ja9xc63-python3.13-rich-tables-0.10.0-dist \
  /nix/store/wck526gdc5rpayqxyjypvl4crhlygwx5-python3.14-beetcamp-0.24.3 \
  /nix/store/q4vsz7p4fr822vghaxk1kxml7lz0a8as-python3.14-coloraide-8.16-dist \
  /nix/store/08v0pz4fnd2k2kqm4ikgdb9vlygs2g47-python3.13-beetcamp-0.24.3 \
  /nix/store/4r07jlc5y6xgqn2b52i7zw191966shnp-python3.14-coloraide-8.16 \
  /nix/store/k5x18a1gkl6wl5pr2sg9xksgard9izhd-python3.14-rich-tables-0.10.0 \
  /nix/store/bngjg1pk38zvhs094jm6kg2bf864cj6p-python3.13-coloraide-8.16 \
  /nix/store/6hxpz9c0q4z4bcbylsx7j8aj44bw0ga6-python3.13-coloraide-8.16-dist \
  /nix/store/1qhj59dvv2ikqcv5j3fddn8glms9cx0x-python3.13-beetcamp-0.24.3-dist \
  /nix/store/q905cjq25fshnn17c02j6x5xa51b1wa5-python3.14-rich-tables-0.10.0-dist \
  /nix/store/kz7vspcx1qbx6hxj1621llqhvxrbm5sy-python3.13-rich-tables-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ns763zxxladkrn9c8l416pqzbgrwk96-python3.14-coloraide-8.16 \
  /nix/store/4mg8dmgssvwaiag5pr6h1m15asy12jwr-python3.14-beetcamp-0.24.3 \
  /nix/store/vb154sd7lmis10g26ki6ayrjpsgifjbn-python3.14-beetcamp-0.24.3-dist \
  /nix/store/90cn5c1kv5jm2kisj43mssyffrvmlykd-python3.13-coloraide-8.16 \
  /nix/store/bmwykm9j972g5swzbfyplnki35k27y9y-python3.13-beetcamp-0.24.3-dist \
  /nix/store/zhm3a59mhwp13g4g1pvcwaggf7mfcibq-python3.13-coloraide-8.16-dist \
  /nix/store/8bj0hms88jp98lbhlyqich4lja7b13rb-python3.13-rich-tables-0.10.0 \
  /nix/store/mkq8nnjpyzgkyqwkfsm7g07dqmp55b4z-python3.14-coloraide-8.16-dist \
  /nix/store/ynp8q7i0dm2mcjjvnyjvaygjgrw45ch2-python3.14-rich-tables-0.10.0-dist \
  /nix/store/xrzxjz3rxwm998i7sp872yyjgyiphrz5-python3.13-beetcamp-0.24.3 \
  /nix/store/fccv0lqz8c7b9mbp5gbvb6zs1bdqcf2p-python3.13-rich-tables-0.10.0-dist \
  /nix/store/2ka4p5agbidlsbm0r09vpkvz7r1jk90k-python3.14-rich-tables-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.coloraide
- python314Packages.rich-tables
- python314Packages.beetcamp
- python313Packages.beetcamp

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.coloraide
- python314Packages.rich-tables
- python314Packages.beetcamp
- python313Packages.beetcamp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.beetcamp
- python313Packages.coloraide
- python313Packages.rich-tables
- python314Packages.beetcamp
- python314Packages.coloraide
- python314Packages.rich-tables
