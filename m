From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics-thop: 2.0.19 -> 2.2.6
Date: Sun, 14 Jun 2026 10:54:59 +0000
Message-ID: <531611.c4701523831@nixpkgs.nixlore.dev>
In-Reply-To: <531611@nixpkgs.nixlore.dev>
References: <531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531611#issuecomment-4701523831
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260614105459.DEQjnJ85rdpINwG5MvG-5XVJ89Ek_wKcs-JTcdEeaQs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531611`
Commit: [`2fbe8c0d29fc91e743a7ff66dd613be5d51b04c8`](https://github.com/NixOS/nixpkgs/commit/2fbe8c0d29fc91e743a7ff66dd613be5d51b04c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fbe8c0d29fc91e743a7ff66dd613be5d51b04c8..pull/531611/head))
Merge: [`80e865230a42f9bb965805e8ae9cbc06ed228560`](https://github.com/NixOS/nixpkgs/commit/80e865230a42f9bb965805e8ae9cbc06ed228560)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27496435766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dmzckwncff0j5szgnfjprirvbfv1msyq-python3.13-ultralytics-thop-2.0.20-dist \
  /nix/store/3ack8jijdbrsnimnjy3pdqv5hdrn6p4c-python3.14-ultralytics-thop-2.0.20-dist \
  /nix/store/h4lkxs47l4bzc4iapa2599526g2d1n54-python3.14-ultralytics-thop-2.0.20 \
  /nix/store/4zgcgsqwgn2xszmdzi5lsxi4j2qb5ffa-python3.14-ultralytics-8.4.51-dist \
  /nix/store/mnb0sj2izs3d5n2fdcrx1h46kg1b1bb3-python3.13-ultralytics-8.4.51-dist \
  /nix/store/yx837kyyqdcscrvrgadls4sj09nc3sx3-python3.13-ultralytics-thop-2.0.20 \
  /nix/store/0ar2qkg5lqldsgw9rz1sl7bgr6k3m238-python3.13-ultralytics-8.4.51 \
  /nix/store/shs2qi5z554zc16550yx7yqr5gr3pswz-python3.14-ultralytics-8.4.51
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9wdn1hk0ls9kzrv8m9ljywln86z2sihp-python3.14-ultralytics-8.4.51-dist \
  /nix/store/bkxfwf3zhwgf1lhm87v7jsvb1if5s6x9-python3.13-ultralytics-thop-2.0.20 \
  /nix/store/3xhgcns0cv6fj7lfiv40p6h9n7l62msp-python3.13-ultralytics-8.4.51-dist \
  /nix/store/gipijm30ggb3h2hm5hlk6s00dsw3glxr-python3.14-ultralytics-8.4.51 \
  /nix/store/0qr24z2gph9l90b879g2g3r2c7dywzlb-python3.13-ultralytics-8.4.51 \
  /nix/store/abv4b3dkmvay5b4b46xcs909wwmp82rw-python3.13-ultralytics-thop-2.0.20-dist \
  /nix/store/r8mqzl4hsp14lzkkw6djiw1p1bck4aww-python3.14-ultralytics-thop-2.0.20-dist \
  /nix/store/grx63934s8cjc61fs95xahs64yidd1b4-python3.14-ultralytics-thop-2.0.20
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0gcy4j14zxvilpqq1mk1xy037dbmqccb-python3.13-ultralytics-thop-2.0.20-dist \
  /nix/store/h25p6js28sdsyp2awzg8fx4j1lbfbxqz-python3.14-ultralytics-thop-2.0.20 \
  /nix/store/12gdjs2dip79vmyyzgb4mslnlj3h3kjf-python3.13-ultralytics-thop-2.0.20 \
  /nix/store/8cvjmad9330qpjzvn76kz8xi03rlw0xy-python3.14-ultralytics-thop-2.0.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0r0lcc6d282s89pfh28qg9iqljfdj804-python3.14-ultralytics-8.4.51-dist \
  /nix/store/f8yisnrpixnjpdkqs5dbj7jh916iwwz2-python3.14-ultralytics-8.4.51 \
  /nix/store/z1lxbg42bzk42g9s76fkkp0bcxv54id5-python3.13-ultralytics-8.4.51 \
  /nix/store/48pnf3188g6qhbvla7nw56mw5y8h8v80-python3.13-ultralytics-thop-2.0.20 \
  /nix/store/kas6wkxrjx647nrv4r6drknpr00pb2yx-python3.14-ultralytics-thop-2.0.20-dist \
  /nix/store/c2bzk8kg4s9si9ha0ld9rqd19i5w57cp-python3.14-ultralytics-thop-2.0.20 \
  /nix/store/6fbd7x3fx4f55hgaxsj7sysr3kmrfryb-python3.13-ultralytics-8.4.51-dist \
  /nix/store/d5yma0pvwg73qmhwsmdxqhvkk59r1dzk-python3.13-ultralytics-thop-2.0.20-dist
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- ultralytics (python313Packages.ultralytics)
- python313Packages.ultralytics-thop
- python314Packages.ultralytics
- python314Packages.ultralytics-thop

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- ultralytics (python313Packages.ultralytics)
- python313Packages.ultralytics-thop
- python314Packages.ultralytics
- python314Packages.ultralytics-thop

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.ultralytics-thop
- python314Packages.ultralytics-thop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- ultralytics (python313Packages.ultralytics)
- python313Packages.ultralytics-thop
- python314Packages.ultralytics
- python314Packages.ultralytics-thop
