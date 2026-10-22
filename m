From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdown: 6.5.2 -> 7.0.1
Date: Thu, 22 Oct 2026 02:53:52 +0000
Message-ID: <566793.c6331529384@nixpkgs.nixlore.dev>
In-Reply-To: <566793@nixpkgs.nixlore.dev>
References: <566793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566793#issuecomment-6331529384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022025352.0pibND6uY9MHzMQMdFSSmxEa6VdtnQXFEiN9Ldw1UfI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566793`
Commit: [`8fa4bb9c06fc4d24d5ace182ab6cd227a43329e8`](https://github.com/NixOS/nixpkgs/commit/8fa4bb9c06fc4d24d5ace182ab6cd227a43329e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fa4bb9c06fc4d24d5ace182ab6cd227a43329e8..pull/566793/head))
Merge: [`4bac5717defe28a4102c6bf6a1ca9635c38e245f`](https://github.com/NixOS/nixpkgs/commit/4bac5717defe28a4102c6bf6a1ca9635c38e245f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39706746388/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pqv2w2j2caxhqzxywbijp2wd4ag5ypr-python3.13-gdown-6.4.2-dist \
  /nix/store/0b655p2l31ndybfcrsdafnaq9mb9n2i1-python3.13-deepface-0.0.100-dist \
  /nix/store/zn95phwa7cf3iafqa84dz3hwz0pigpqn-python3.13-deepface-0.0.100 \
  /nix/store/amxrpc9p4906zysr86r6ipd0frnvjw4d-python3.13-retina-face-0.0.17-dist \
  /nix/store/cf094rd9kbas7xk7k7s8dz8y3lznpl05-python3.13-mjviser-0.0.14 \
  /nix/store/9bm0648nnc4y2r913qig8avncyrb0k54-python3.13-retina-face-0.0.17 \
  /nix/store/bc9rkxzb6b4vwl2hz7kyqdhp22s6akfz-python3.14-gdown-6.4.2-dist \
  /nix/store/1x9xmkb68jfhqpzp1z6ij1s807fhg2h0-python3.14-viser-1.1.1-dist \
  /nix/store/83nqxs42w793jvga9m677n2vc7s2p0q2-python3.14-gdown-6.4.2 \
  /nix/store/45qpw9rjzxrvabf7z83635r311p13bi6-python3.13-viser-1.1.1-dist \
  /nix/store/h6zli4sp2nwrp90vyaf75gk9gmd6zf1c-python3.14-gdown-6.4.2-dist \
  /nix/store/s8lvh59557b2817p5ybcpvbw56pzn6hl-python3.14-gdown-6.4.2 \
  /nix/store/1mp1m63bmaad9k95ignn9ry4fgdhrd0v-python3.13-mjviser-0.0.14-dist \
  /nix/store/8xmi9rnjrw4jwm2p6rzsndfbgiic24fi-python3.14-mjviser-0.0.14 \
  /nix/store/f0rji7nq6whjxh62isn462m1s6mq2pxn-python3.14-viser-1.1.1 \
  /nix/store/fk4xydiclnlxd7pv5yqklx2xqz1kqrpb-python3.13-gdown-6.4.2 \
  /nix/store/c8pl1xhfsqhq3rc96dkaillx5znnfw1r-python3.13-viser-1.1.1 \
  /nix/store/dv1dbcrxjibv2xl4a07vj1q6zilqra8x-python3.14-mjviser-0.0.14-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8x38lf4n666snw6z3m7nclzzcbfrqgd-python3.14-gdown-6.4.2-dist \
  /nix/store/08rfyz0miasn3dlngj6igmki2wkjyd4k-python3.13-deepface-0.0.100 \
  /nix/store/g2nwicgc91ar123x28l5iysjc6i1c65j-python3.13-retina-face-0.0.17 \
  /nix/store/772amfjm0jz6l3jkgzrc227zv6n8y6is-python3.14-gdown-6.4.2 \
  /nix/store/avknw1vgxnbhhbffpaif3my877h6gx6f-python3.13-viser-1.1.1-dist \
  /nix/store/j2gy25x67wi16ibjhhbll85xdgb8z62d-python3.13-gdown-6.4.2-dist \
  /nix/store/i75a6dwlw60bxj5g0gajwlcc0gz4lj5h-python3.13-mjviser-0.0.14 \
  /nix/store/m6aga5sgsx6h5arpqlcpn4m5g6m3k5cx-python3.14-mjviser-0.0.14-dist \
  /nix/store/4rgnyzflbwmch41jv3h72dqw0mcc3w8l-python3.13-deepface-0.0.100-dist \
  /nix/store/riyia13s1dlgsp95w55fwm245jlk6967-python3.13-gdown-6.4.2 \
  /nix/store/y4a8kbbk6nvrcvlljc9ak55dfa15b9wl-python3.13-mjviser-0.0.14-dist \
  /nix/store/14b1p5k4x4gr53kcc4r449dwhs8qd095-python3.14-gdown-6.4.2-dist \
  /nix/store/js7vdklyj9m7mlzqm9mwmsiwgwdd4nzm-python3.14-gdown-6.4.2 \
  /nix/store/x39xw2cq6gqmc8qb1y0izw1i2mr1y47s-python3.14-mjviser-0.0.14 \
  /nix/store/987i00rjr8ljzkl4462d3xk7j6ypj6c0-python3.14-viser-1.1.1-dist \
  /nix/store/1w8pz2pfn423zfl7f420ysnlm0nfnn9b-python3.13-viser-1.1.1 \
  /nix/store/3j0qrv2asdsa0p6fniwjd0qy4x0hdz3f-python3.14-viser-1.1.1 \
  /nix/store/pd1q8f59mazzjl5pshqp58kn0vf9d224-python3.13-retina-face-0.0.17-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gsgrb26d9cdvg5hp27lvbxbwclzmhglc-python3.13-viser-1.1.1 \
  /nix/store/abfjv3vcxd5kl66yyffv9znxa7irngkn-python3.13-viser-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- gdown
- python313Packages.gdown
- python313Packages.mjviser
- python313Packages.viser
- python314Packages.gdown
- python313Packages.retina-face
- python313Packages.deepface
- python314Packages.viser
- python314Packages.mjviser

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.gdown
- gdown
- python313Packages.mjviser
- python313Packages.viser
- python314Packages.gdown
- python313Packages.retina-face
- python313Packages.deepface
- python314Packages.viser
- python314Packages.mjviser

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- gdown
- python313Packages.gdown
- python314Packages.gdown
- python314Packages.viser

  :white_check_mark: 1 package built:

- python313Packages.viser
