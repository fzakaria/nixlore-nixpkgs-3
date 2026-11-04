From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stripe: 15.5.1 -> 17.2.0
Date: Wed, 04 Nov 2026 08:29:22 +0000
Message-ID: <558060.c6626292119@nixpkgs.nixlore.dev>
In-Reply-To: <558060@nixpkgs.nixlore.dev>
References: <558060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558060#issuecomment-6626292119
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104082922.p9Umd3AqIukUw3Ozy_rbT08nG2ODjDb2Ov3DH5gDM-8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 558060`
Commit: [`6b5792a602d3118720c6ad4c775528cd667bd70c`](https://github.com/NixOS/nixpkgs/commit/6b5792a602d3118720c6ad4c775528cd667bd70c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b5792a602d3118720c6ad4c775528cd667bd70c..pull/558060/head))
Merge: [`cfcc955b5942f8d6fef40be3d73c2a10e8b08ef4`](https://github.com/NixOS/nixpkgs/commit/cfcc955b5942f8d6fef40be3d73c2a10e8b08ef4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798653686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f34aj24k548wlfy74szsw42g5zwf9fzq-gigalixir-1.15.0 \
  /nix/store/csrbbvcq160dg3yip2g0glrrfqgpf2aw-python3.13-stripe-16.1.0-dist \
  /nix/store/klpm7726c9zpc24x565q2iqrv69gvv7a-python3.14-stripe-16.1.0 \
  /nix/store/imnqchdaz6klyypk7dgv3hf2ixc6i5ln-python3.13-stripe-16.1.0 \
  /nix/store/gvqv80gnnl1y49xd6xipnfck0yx85b7l-gigalixir-1.15.0-dist \
  /nix/store/0a2a2hmyx3sl4pyyxsidld9bmqsbw1y6-python3.14-stripe-16.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8d3s5h1ks8dz4x807yg30807vr3ary5n-gigalixir-1.15.0 \
  /nix/store/xlwpqm750q93frrbxsnd973hd3134hjz-python3.13-stripe-16.1.0-dist \
  /nix/store/gb1ig1lbl5ac038rhzx2sr20nhbvy2r2-python3.14-stripe-16.1.0-dist \
  /nix/store/k2c1m3j1s15bprhzq9djydfjprk9b1c5-python3.14-stripe-16.1.0 \
  /nix/store/2ykdg5851c2x8s81nildm7i5j3dy26ak-gigalixir-1.15.0-dist \
  /nix/store/ayrfcr0dh8i6an4afbysy3lyjpw03054-python3.13-stripe-16.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqx93pfk3m1n8qm6avsfh1l6i1z925pn-python3.13-stripe-16.1.0 \
  /nix/store/h4zp5y8bd02mnr6lhlqyl7fkl0bd04id-python3.13-stripe-16.1.0-dist \
  /nix/store/mgzdwnjw2jxgfg04rpzid1ldl901r185-python3.14-stripe-16.1.0 \
  /nix/store/0qmzchzm8ihwdnw83vms56jq4b5g9swv-gigalixir-1.15.0 \
  /nix/store/ppvgrkyvyjic7hvdmknhwsp02hc804gj-python3.14-stripe-16.1.0-dist \
  /nix/store/ivkba4g843c5kgyq3ddamfj5j1vnxqpm-gigalixir-1.15.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stripe
- python313Packages.stripe
- gigalixir

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stripe
- python313Packages.stripe
- gigalixir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gigalixir
- python313Packages.stripe
- python314Packages.stripe
