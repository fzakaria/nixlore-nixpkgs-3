From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rebulk: 6.0.1 -> 6.0.4
Date: Thu, 12 Nov 2026 16:14:18 +0000
Message-ID: <587054.c6829047713@nixpkgs.nixlore.dev>
In-Reply-To: <587054@nixpkgs.nixlore.dev>
References: <587054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587054#issuecomment-6829047713
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112161418.xreH3u8U571lOgsG6WHjVpuRoM0J5LS_K6rdxUMHhtY@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587054`
Commit: [`2076dffb006f54336722aa1ee72e844998ac74e0`](https://github.com/NixOS/nixpkgs/commit/2076dffb006f54336722aa1ee72e844998ac74e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2076dffb006f54336722aa1ee72e844998ac74e0..pull/587054/head))
Merge: [`05c0b4561b0dfd5b62b72325b556b632b3e03b12`](https://github.com/NixOS/nixpkgs/commit/05c0b4561b0dfd5b62b72325b556b632b3e03b12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43252365649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kf3q4d83ai1rjwfpbl0zlhf2czja1vpm-python3.14-rebulk-6.0.2 \
  /nix/store/sw4bfg00jyzih9kvcj8pqvvi7cqqkyky-pgsrip-0.2.1-dist \
  /nix/store/6bn6vqb5d7mql57xlmn0mjksp53xvshq-python3.13-pgsrip-0.1.12-dist \
  /nix/store/8y1k4sch6r0vz9a8cg1x6glw2wvga6ia-fastflix-6.3.2 \
  /nix/store/qymxws5i3ywjag73b48a3ry20dqwkpdf-python3.13-trakit-0.4.0 \
  /nix/store/7iy5x8w8a0416wdaz86mqbjmp9qxdf68-python3.13-rebulk-6.0.2 \
  /nix/store/kan35qrddjyshrgmgb4b6gx9j2nhcx1b-python3.13-pgsrip-0.1.12 \
  /nix/store/swf63na7wa4kg08rvwfrd3vi5x8hwv9h-python3.13-trakit-0.4.0-dist \
  /nix/store/cdsy49ms1y50s99ivlj0m6pmallsfa5j-python3.14-rebulk-6.0.2-dist \
  /nix/store/fsp9cgk979jqxjfq61dssjybcm3f3a9v-python3.13-rebulk-6.0.2-dist \
  /nix/store/mlrv0j8hivj2agxfw60yq2iqpj4j04a4-python3.14-trakit-0.4.0 \
  /nix/store/9w8a8qf9bdyl90wiqhy926lkjfy2mbvc-python3.14-pgsrip-0.1.12-dist \
  /nix/store/l66rsds20n8hkz641aclp9p1n8wwk0wb-python3.14-trakit-0.4.0-dist \
  /nix/store/pr0r75dqp27yz5vdq5nsk9vczda6i8fa-pgsrip-0.2.1 \
  /nix/store/85qgm9vabbz2pajwz6d8r1skcpr875pd-python3.14-pgsrip-0.1.12 \
  /nix/store/f9hczpcqhdym34ssmsnmkppdnycms80w-fastflix-6.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jszkbk815kbsbwknifnf66ya7m5yrxqn-python3.13-trakit-0.4.0-dist \
  /nix/store/4y20vl9bpbd826nxqg3qx5zsv1y5rpjh-python3.13-trakit-0.4.0 \
  /nix/store/dqlbmmq3ww3d9mb7svzwf81r59ybd7rw-python3.13-pgsrip-0.1.12 \
  /nix/store/yy5srvcl5nmgzickd2jsxxmfcgzxhwl4-python3.13-pgsrip-0.1.12-dist \
  /nix/store/j3cfb54byi1phnax0sq7c5wzbpql0cd4-python3.14-rebulk-6.0.2 \
  /nix/store/hr8zlgh285flzsiqyngnlgagqfb7gcni-pgsrip-0.2.1 \
  /nix/store/9srpf9g4qhk50zc4v8p5yxfli42mpnkj-pgsrip-0.2.1-dist \
  /nix/store/mwxkbxq887h954ra2j98f3g7ibdimym7-python3.14-pgsrip-0.1.12 \
  /nix/store/mxwmpx6f8j4nx6wl8vvnzdp3vjfh9rva-python3.13-rebulk-6.0.2 \
  /nix/store/qsjsv7l6nlzv9nppsvpz3pgk0rasnr60-python3.14-trakit-0.4.0-dist \
  /nix/store/648vqnx6wqbh14jpb1m0gd14zl4z9nfj-fastflix-6.3.2 \
  /nix/store/sm2gjnckkb6g6b2mpfnib79bxn2zrglp-fastflix-6.3.2-dist \
  /nix/store/979b2190icwrbjkfnayf2jin0qyz57n0-python3.14-pgsrip-0.1.12-dist \
  /nix/store/kz96v4lgxmx0whli24zir8pi4dmb0f9x-python3.14-rebulk-6.0.2-dist \
  /nix/store/697bl0lxn73ms2libvdwrn83ny9lrcy6-python3.14-trakit-0.4.0 \
  /nix/store/ddf8hsb5w7sg4fs7qan3rzpx17pdrlw0-python3.13-rebulk-6.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40rr0hdkabgw9g9lawxbg252pxxf23hd-python3.14-trakit-0.4.0-dist \
  /nix/store/s7r6spqzsab5ys9p5byyh9lznysa6hc9-python3.14-trakit-0.4.0 \
  /nix/store/955gcysirpr9irwyqham4557b4hiw7jc-python3.13-trakit-0.4.0 \
  /nix/store/55m01wl2ym6fdncxc9xij9pss22y9fnq-python3.14-rebulk-6.0.2 \
  /nix/store/piiai9r1laa4icbz3vpkldm2h3w8f30j-python3.13-trakit-0.4.0-dist \
  /nix/store/7w7148aflb54vck5plv1r4860qnx9jbv-python3.13-rebulk-6.0.2 \
  /nix/store/bjyznar47yngra3rfk6mnlcgxl42g0j2-pgsrip-0.2.1-dist \
  /nix/store/jfh2r7ly3sn1v6n6g9iy9z8fskjd9vdm-python3.14-rebulk-6.0.2-dist \
  /nix/store/fn4zzy74slb19a5q7q00dvbkv25hb2mi-pgsrip-0.2.1 \
  /nix/store/vfkcgv825p0cw38d94kgl74cbj4r6357-python3.13-pgsrip-0.1.12-dist \
  /nix/store/03yh1ls9qlcbcl6aa3w2c3idwrpzbzhg-python3.14-pgsrip-0.1.12-dist \
  /nix/store/rm84nnyx8mnrwaacy90fks6m9ysmp1nv-python3.13-pgsrip-0.1.12 \
  /nix/store/2x0wg8l4q3fqclzmfmakwrzj56yvipb4-python3.13-rebulk-6.0.2-dist \
  /nix/store/73nvj5nw4zrgdh6y6j7hly1qycldpznh-python3.14-pgsrip-0.1.12
```
---
### `x86_64-linux`

  :x: 11 packages failed to build:

- mnamer
- flexget
- mpvScripts.autosub
- python313Packages.knowit
- python314Packages.guessit
- python314Packages.knowit
- python314Packages.subliminal
- sabnzbd
- upsies
- python313Packages.guessit
- python313Packages.subliminal

  :white_check_mark: 8 packages built:

- fastflix
- pgsrip
- python313Packages.pgsrip
- python313Packages.rebulk
- python313Packages.trakit
- python314Packages.pgsrip
- python314Packages.rebulk
- python314Packages.trakit

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- mnamer
- flexget
- mpvScripts.autosub
- python313Packages.knowit
- python314Packages.guessit
- python314Packages.knowit
- python314Packages.subliminal
- python313Packages.guessit
- python313Packages.subliminal
- sabnzbd
- upsies

  :white_check_mark: 8 packages built:

- pgsrip
- python313Packages.pgsrip
- python313Packages.rebulk
- fastflix
- python313Packages.trakit
- python314Packages.pgsrip
- python314Packages.rebulk
- python314Packages.trakit

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- flexget
- mnamer
- mpvScripts.autosub
- python313Packages.guessit
- python313Packages.knowit
- python313Packages.subliminal
- python314Packages.guessit
- python314Packages.knowit
- python314Packages.subliminal
- upsies

  :white_check_mark: 7 packages built:

- pgsrip
- python313Packages.pgsrip
- python313Packages.rebulk
- python313Packages.trakit
- python314Packages.pgsrip
- python314Packages.rebulk
- python314Packages.trakit
