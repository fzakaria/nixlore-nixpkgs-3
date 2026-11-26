From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: 1.33.0 -> 2.1.0
Date: Thu, 26 Nov 2026 03:11:53 +0000
Message-ID: <593024.c7181483618@nixpkgs.nixlore.dev>
In-Reply-To: <593024@nixpkgs.nixlore.dev>
References: <593024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593024#issuecomment-7181483618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126031153.2gKQHXXsa3nG4V6JnFVXhqw56sH-VDWeLbW_822_sUw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593024`
Commit: [`c94999fb31c16ff4c58f2b3f6a6ec435807f11e2`](https://github.com/NixOS/nixpkgs/commit/c94999fb31c16ff4c58f2b3f6a6ec435807f11e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c94999fb31c16ff4c58f2b3f6a6ec435807f11e2..pull/593024/head))
Merge: [`5e9b70aeb66706aa0898d3e902fda0031ac6a366`](https://github.com/NixOS/nixpkgs/commit/5e9b70aeb66706aa0898d3e902fda0031ac6a366)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45746114683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wk93vgdv5n6rcp753h1mrigqby2jz4c9-python3.14-reptor-0.35-dist \
  /nix/store/kwabsrcq8zm57rh962gigcga5xnan5cb-python3.13-reptor-0.35-dist \
  /nix/store/ya9w01rnj5rplyrlljybchs5lscp469y-python3.13-reptor-0.35 \
  /nix/store/mpsvzi22rqa5xcjdd5nr6rwp1iw2iq4m-python3.14-deepl-2.0.0-dist \
  /nix/store/sqpasxjln60hbadf3cakh0dg4jxi8x8i-python3.14-reptor-0.35 \
  /nix/store/71nc3id56qd14xd1b2myy87vp42l8kar-python3.13-deepl-2.0.0 \
  /nix/store/j577m7svy7hxj8rgfsg2qr0apwshr4hn-python3.14-reptor-0.35-dist \
  /nix/store/y24rangh7dik8908pqfsnbs64czahb7a-python3.14-reptor-0.35 \
  /nix/store/ni51jp1dxdaca3axjdsiz0dqc8hskyh9-python3.14-deepl-2.0.0 \
  /nix/store/3zkq244vaa6pxj3l7xgadvy0awjw6a9s-python3.13-deepl-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnixxml35g7vanb0ih6i3l1d65yq6xk2-python3.13-reptor-0.35-dist \
  /nix/store/0ipfdv1cg9bsgwlbras02nnw2mf6wrxh-python3.13-reptor-0.35 \
  /nix/store/glq0lbpvdhs8h40rp9n6xkpn1b58qmqq-python3.14-deepl-2.0.0 \
  /nix/store/bjhqxp0qfrj9j0lcy0crskvnahjwwmbd-python3.14-reptor-0.35 \
  /nix/store/mm9law740lbpnnnfjwnjcg0i1cw056f5-python3.14-reptor-0.35-dist \
  /nix/store/axi72d44m2c7qxm4ay8kmnnvqvhrx8ps-python3.14-deepl-2.0.0-dist \
  /nix/store/0g142wx0nsv7ksqjk4savxyxff2zz8if-python3.13-deepl-2.0.0-dist \
  /nix/store/6l7xwbxlash5vvawrnia8wsqbrdzj0py-python3.14-reptor-0.35 \
  /nix/store/jd376pqzk3xg7s9gmlrb6p0mqkf8grsd-python3.13-deepl-2.0.0 \
  /nix/store/5lna59sqzw1rkv4q4kbw6rvrzgcilz04-python3.14-reptor-0.35-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6naxparwn9s6inv5dq13cyvnv029kvqk-python3.14-deepl-2.0.0-dist \
  /nix/store/xmg7m5nw0gnvmizmry0dgkbdl48c8g50-python3.13-reptor-0.35-dist \
  /nix/store/898jv5wl26zg0nlg125xg9q1q7bpzhxb-python3.14-reptor-0.35-dist \
  /nix/store/5v682nhlxyls05439i41ahigi669smbv-python3.14-deepl-2.0.0 \
  /nix/store/xhacpy7b7z34glv7cxy7pwbs9pd8c71n-python3.14-reptor-0.35-dist \
  /nix/store/y3c9a9ancfzk7c5fvcck5rpziwddxa8j-python3.14-reptor-0.35 \
  /nix/store/cgrlrsajva9pbal3ypi7p5y1q1r5r509-python3.13-deepl-2.0.0 \
  /nix/store/6kv38s7l9q7c7wxnp91v16akg3j48x95-python3.13-deepl-2.0.0-dist \
  /nix/store/j3wd3d5pzfl4g4j2x2y5vsgc79zqfcvv-python3.14-reptor-0.35 \
  /nix/store/sz2xld34874fcsz769i9g72m52rdra12-python3.13-reptor-0.35
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.deepl
- python313Packages.deepl
- reptor
- python314Packages.reptor
- python313Packages.reptor

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.deepl
- python313Packages.deepl
- python314Packages.reptor
- reptor
- python313Packages.reptor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python313Packages.deepl
- python313Packages.reptor
- python314Packages.deepl
- python314Packages.reptor
- reptor
