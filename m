From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.39 -> 0.7.42
Date: Thu, 22 Oct 2026 06:44:01 +0000
Message-ID: <569293.c6334555118@nixpkgs.nixlore.dev>
In-Reply-To: <569293@nixpkgs.nixlore.dev>
References: <569293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569293#issuecomment-6334555118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022064401.kXUcBAEegypd9M02yrrrM6Z8po9IOkCkLayvPuByd5I@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569293`
Commit: [`65a3276007298b502722254e13533361473c3292`](https://github.com/NixOS/nixpkgs/commit/65a3276007298b502722254e13533361473c3292) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65a3276007298b502722254e13533361473c3292..pull/569293/head))
Merge: [`e18d67201ed17be9ecc35f87abcb517594a2a6d4`](https://github.com/NixOS/nixpkgs/commit/e18d67201ed17be9ecc35f87abcb517594a2a6d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39604386485/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwp59027yvq945p5v70l3ixlkailwxvs-dnf5-5.4.6.0 \
  /nix/store/ipmzwgrf8ilxz2213cx5j1pr8vzxyr49-mamba-cpp-2.9.0 \
  /nix/store/b6xdhmi452p1v5lwfixydhi11md84fy8-python3.13-libmambapy-2.9.0 \
  /nix/store/s1j0g6mdr1k0470aphbn5gvfl4zwx6j6-rpm-ostree-2026.1-devdoc \
  /nix/store/jiri18f86vxhqr5y5f2kkkiwsxw6l7zz-python3.13-dnf4-4.24.0-py \
  /nix/store/5hndg9dvl8lhqbwzixzrlqakwbchlg0g-libmamba-2.9.0 \
  /nix/store/nq08933xvnbvqjqiasf0r5wvj2v1cm87-python3.14-conda-26.5.2 \
  /nix/store/pnvqf2vmiwzz98w86rnr6z8xqd52sfrn-python3.14-dnf4-4.24.0 \
  /nix/store/mpm5vsxhf00s9pznhhb0maqb1xjj8fkd-python3.13-dnf4-4.24.0-man \
  /nix/store/gsaa3408hm7p2ppfmh8d0apy026r452i-microdnf-3.10.1 \
  /nix/store/wjmhs02389bldafqid765d3ncgss0wy6-rpm-ostree-2026.1 \
  /nix/store/80rny0mv2lhqlg6ghbg2yzc007797c0w-dnf4-4.24.0 \
  /nix/store/8zvfwnm3bcrbvcj26b0r1nblz2xpq0nm-libdnf-0.76.0-dev \
  /nix/store/l20760r1xayz3rpv3m7xzzlsrb61crp4-python3.13-conda-26.5.2 \
  /nix/store/cnkx1297b05h6fxm1dlvcb1nqm1fddzg-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/f0ha7gzi11xjk1j1y0gjbrah7293z32n-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/26iq1k09bqij5a1la7wwkvyxpnqlq8rw-python3.14-dnf4-4.24.0-py \
  /nix/store/cl6ckrnmp9bbgbf3scsp50fxn6xhllnc-libdnf-0.76.0 \
  /nix/store/4i2j7vjpc6p4m2vppma3by2pdl1gmjci-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/6bmdkqgly30p96kln9s50llr9gdzagmh-python3.14-dnf4-4.24.0-man \
  /nix/store/hi7nx57b76myk8fyzx84l0g2x1n9gy35-rpm-ostree-2026.1-dev \
  /nix/store/b1whpmm8y2nkw80s0rb528rfcph6yjfx-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/mjxw4ag8fbfpfjyk2hc9wajkbwjbprxw-python3.14-conda-26.5.2-dist \
  /nix/store/5s703k2kccplj3s3bvsx7zxm88jqk328-libdnf-0.76.0-py \
  /nix/store/jslyggvbzldkaslk8jzi357rcs5zbj8w-tdnf-3.5.9 \
  /nix/store/d9ll2s3fp2hsny2cihl8h0ik1d3410hb-python3.13-dnf4-4.24.0 \
  /nix/store/y6m6b8jzsgc3g6zvryfa7qa9pr3s3hl5-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/cggks89a7z34f597bwl14l5wr1y8430p-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/a5ps46cq93avkss27aklfk1h1c6wca5j-libdnf-0.76.0 \
  /nix/store/j195fr7z523xf6qp1wkkmq08lhnzm0fr-python3.13-conda-26.5.2-dist \
  /nix/store/g7x3sy3kkkzs6nmpr1z6n30skbzg82k9-python3.13-libmambapy-2.9.0-dist \
  /nix/store/7s2ngnqh53sc6czv26lzia3d9mjzdd9j-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/v5y8m3q4b5p1sgjkf90z6x6dib33xbsn-dnf4-4.24.0-py \
  /nix/store/2pmbp3wwdf0gb4fql6vywpfgq8fj3qay-micromamba-2.9.0 \
  /nix/store/z28vz76bfz07sz678hvhr2my2bzbcf71-libdnf-0.76.0-py \
  /nix/store/yv9r3n06nvagm4g43s1z72yczs4q8zj5-dnf5-5.4.6.0-man \
  /nix/store/kd3n7z302ral7zmqb1gwnygazdri2kbn-libsolv-0.7.40 \
  /nix/store/gv7pnmq626qpb1swksrk1gzy2xdnnsk5-python3.14-libmambapy-2.9.0-dist \
  /nix/store/6rqd3h5ms15dik3hiczqdi90msjpbap4-libdnf-0.76.0-dev \
  /nix/store/jyaxfy3399mc92s5v9mhx16nivhggg2f-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/xaa820dbw9kindbqxajwc9l1sbshyp37-python3.14-libmambapy-2.9.0 \
  /nix/store/9wkwcgn3238b2icjw10mw60npp1z23i6-rpm-ostree-2026.1-man \
  /nix/store/b54l32vw7z92v9kqaw0wrm84731lk69b-dnf4-4.24.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/av20bh9b9zkypkx3p6c3jmj7awg0p4j1-libmamba-2.9.0 \
  /nix/store/d9df7h25x716l77jjrrz0647s9zvzk0k-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/fhv67cky3nmr9lrf22ywvf22n370amjh-dnf4-4.24.0-py \
  /nix/store/3jqd46q2igamvi1v8x91rarbcdnjkkr1-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/48kpnz6mdsazihjfypw6r9103rgmsdwb-python3.13-dnf4-4.24.0 \
  /nix/store/n9lb8hv897mjxw7qfcph90fsi3ds9c18-libdnf-0.76.0 \
  /nix/store/2nj3aqfwcp5fscjc563kw0cs5d20yjq4-python3.14-dnf4-4.24.0-py \
  /nix/store/1y6wpvnyd879zlijmkz5grim6qyjjz1r-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/0d1j848szzmb4j2pnhcqbc1mq5hxhf1p-python3.14-conda-26.5.2 \
  /nix/store/m1527c3nbf8znzvxkbh9hbjpcxaqba66-libsolv-0.7.40 \
  /nix/store/gfvwnassfhvnnmyakqimx263zkpdssyv-python3.13-conda-26.5.2 \
  /nix/store/6ybq5lzyaqgm0hjkmfj2nz933xw6k936-python3.13-libmambapy-2.9.0 \
  /nix/store/wcqa837r11j9mb65x5ig5vgakzh0jcbq-libdnf-0.76.0-py \
  /nix/store/7miy63w7bg4hcjcrac1zldblljmgfxs3-rpm-ostree-2026.1-man \
  /nix/store/jadpf7c8741apxzwjyqq9j12mxqb6wvj-rpm-ostree-2026.1 \
  /nix/store/9jyq0jwg5n9ghpf9rgjxj7xzhmyw44bp-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/xibh69j59gm3lwagf43k42djkmpihgds-python3.14-conda-26.5.2-dist \
  /nix/store/06jv0jqddm1xsh56hd2jjj50ryf9ri66-libdnf-0.76.0-dev \
  /nix/store/x27d90sqkv6g25qkqksdvkcaaqrg953b-python3.14-dnf4-4.24.0 \
  /nix/store/vw8z0s4x64ql02qpyqi6n8ynnq7h5s9d-dnf5-5.4.6.0 \
  /nix/store/1ql5az0gxb6bgmy166dghp1hjzc9h0b7-python3.14-dnf4-4.24.0-man \
  /nix/store/d5bg9ag4j3vik8lr1rszcg5zqxxji8hi-python3.13-libmambapy-2.9.0-dist \
  /nix/store/m5in6sxxpq02jwp6siw6jfifckd87fy7-python3.13-dnf4-4.24.0-py \
  /nix/store/jmcd080hd77akbb4d074qgfx4yjbazxl-libdnf-0.76.0 \
  /nix/store/mbgaf321yw3358w5rxdid27w4i4lz7d4-dnf4-4.24.0-man \
  /nix/store/mkw4zi3456xl6xas5iiam2gqswfa255c-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/2kd7q1ky1ncjaghxargbmcz3mcxz97g9-rpm-ostree-2026.1-dev \
  /nix/store/m4n0kzb4610glzmbfpks1nkyb1wdrxj6-python3.14-libmambapy-2.9.0 \
  /nix/store/ni9dhif56r6lrjkij47hmc3m0c70nwb3-libdnf-0.76.0-dev \
  /nix/store/vj5nmijarl8c9dvyfh10vxbm646vxdqr-libdnf-0.76.0-py \
  /nix/store/3l9jk6gzjfm4zjclgvijyrn13a6na6b8-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/kwkbamgnlg1iwjbh182n6xfgzf0qsq41-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/v4yqxli0sfarvpcg7wnvxkscq1b7klm6-tdnf-3.5.9 \
  /nix/store/cwc3ibbzl4ccvy1n13addzqp1w7xlfcs-python3.13-conda-26.5.2-dist \
  /nix/store/bz278f2dxr8d74pq0r1j4bkckfnz0y4d-dnf4-4.24.0 \
  /nix/store/qhza95b8m028sxf1aa5zrq5kxqspkjgq-rpm-ostree-2026.1-devdoc \
  /nix/store/vr2gjgj3yyj6qrwnp6v71qan4qgida54-microdnf-3.10.1 \
  /nix/store/s7gxpivjf4bbczp2g976dql8v2gljzxp-micromamba-2.9.0 \
  /nix/store/6760vplkmif9x1g1lfhnxbmrrya2h0qi-python3.14-libmambapy-2.9.0-dist \
  /nix/store/vl5cdg7yx5fs4h2mhyz85y7mg1gna4cs-python3.13-dnf4-4.24.0-man \
  /nix/store/jal6afj8afgjxag839p06cmz2ybinlfi-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/57p9bpfsjmplxbzi1ny26z8sv9dz9l6s-mamba-cpp-2.9.0 \
  /nix/store/xwjfz2fb8442vz1x6c0vgp7jy844lamv-dnf5-5.4.6.0-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1da6pbb353jp7b0bnbx22xz7bcpcppgd-fido2-manage-0-unstable-2025-06-06 \
  /nix/store/c6rwc74yifbfa4hca8kainhcc523df4p-python3.13-conda-26.5.2-dist \
  /nix/store/d1ny17y4psvzs6a7zyq4335h200h4n45-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/68g35iydd9kqcngjy9kc9kifi701n469-python3.14-libmambapy-2.9.0 \
  /nix/store/j6klv4k88g7mdjvmff5ym0i9hglfciki-python3.14-conda-26.5.2 \
  /nix/store/bas7wyzvjnlmgqvsr3flf83fzl7kipfn-python3.14-libmambapy-2.9.0-dist \
  /nix/store/mk480i64j3jdq624i38idygvr08nb7pi-libmamba-2.9.0 \
  /nix/store/q3h0bi1cql9196zz30lpg81hww1bncx0-micromamba-2.9.0 \
  /nix/store/9j8cgmbwjbx3x749ax134gm59fyx1v4h-libsolv-0.7.40 \
  /nix/store/ky7cr5lgkdj78b5730msiyixp256raaq-python3.13-libmambapy-2.9.0 \
  /nix/store/k93lxyqfqi89j6bmh22r2jjb7fdyndx7-python3.14-conda-26.5.2-dist \
  /nix/store/c4qxlkl9y660sisqwq5dhnbfb9raplvc-python3.13-conda-26.5.2 \
  /nix/store/glfwj06nfcqm79n9sc2bi5hjwh7ahlfk-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/f55w61w8wphymjwni4llmj7apikn2b3z-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/9v3cwyf7j8xc498rakv5fhzixbv2qf5c-python3.13-libmambapy-2.9.0-dist \
  /nix/store/vfyafrc9x0nvyx8p4sadw9i3nrmx306j-mamba-cpp-2.9.0 \
  /nix/store/8haaaqjwnh987m7jn3mc3hlpqa2cjndz-python3.13-conda-libmamba-solver-26.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- dnf-plugins-core (python314Packages.dnf-plugins-core)
- libdnf (python314Packages.libdnf)
- dnf4
- libsolv
- dnf5
- libmamba
- mamba-cpp
- micromamba
- microdnf
- python313Packages.dnf-plugins-core
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.libmambapy
- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python314Packages.dnf4
- python314Packages.libmambapy
- rpm-ostree
- tdnf
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- dnf-plugins-core (python314Packages.dnf-plugins-core)
- libdnf (python314Packages.libdnf)
- dnf4
- libsolv
- dnf5
- libmamba
- mamba-cpp
- micromamba
- microdnf
- python313Packages.dnf-plugins-core
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.libmambapy
- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python314Packages.dnf4
- python314Packages.libmambapy
- rpm-ostree
- tdnf
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
