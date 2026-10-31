From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-protos: 1.0.455 -> 1.0.656
Date: Sat, 31 Oct 2026 07:27:49 +0000
Message-ID: <509417.c6540612492@nixpkgs.nixlore.dev>
In-Reply-To: <509417@nixpkgs.nixlore.dev>
References: <509417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509417#issuecomment-6540612492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031072749.SuRCNBdzzy-iAEjbCweeUXSKgFZbhAocfnzQLg3Slxo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 509417`
Commit: [`e22fb947efb94212877f7254f06e98262a928c02`](https://github.com/NixOS/nixpkgs/commit/e22fb947efb94212877f7254f06e98262a928c02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e22fb947efb94212877f7254f06e98262a928c02..pull/509417/head))
Merge: [`6245255d043c2254abbcb4988b19f8b5c06de9df`](https://github.com/NixOS/nixpkgs/commit/6245255d043c2254abbcb4988b19f8b5c06de9df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180306633/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1knh84wc3mqbvqd447zk25nmqk6in768-python3.14-dbt-protos-1.0.615 \
  /nix/store/3h1pfy9sijb42nvk7974bbsp95w406gg-python3.13-dbt-protos-1.0.615-dist \
  /nix/store/adlkgh6h66y3yc70k836cdnaw83kh8fw-python3.13-dbt-protos-1.0.615 \
  /nix/store/w6lanvp042bfc6x0x90f7bprbc2fh7np-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/j183wfgcfg7fy2yrhv18l7ij73pc5lp0-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/38y9aj31dc4c5kd3x69bk89gjvk9j9gd-python3.14-dbt-protos-1.0.615-dist \
  /nix/store/gjczz9i281k3cyl76qy75w2y2clc8ak7-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/j8hry68r5ip7skf15gjf0sqwx6i98a4p-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/y6bvcbf4h3b5pzk6ni2gibkh11ifa82y-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/1hr6a256kf7vkgfpx8a16xwa34c2zsbr-python3.13-dbt-adapters-1.24.5 \
  /nix/store/fwsjzgm68xcy1zf1l22daf4smrpdvgg8-python3.14-dbt-adapters-1.24.5 \
  /nix/store/6g8v9syf3355w83xxwh2dvhi340dp00d-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0kmrxjaxi12h2qw8ibk2rg5jrncwizqp-python3.14-dbt-protos-1.0.615 \
  /nix/store/yqxvjvp855mykhhx11ls5fy7pvzpwwya-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/2hxl363jkagj27xf7sm4nnjc85gg3ngq-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/qhqdzm26sy4sp1vkgk11b50avhw80ij1-python3.14-dbt-protos-1.0.615-dist \
  /nix/store/dp0d1nxq7fjjrfrx10638pm63w03jydd-python3.13-dbt-protos-1.0.615-dist \
  /nix/store/kgqjn6hkyx08h4sqzfznxl5k7317v07m-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/i2lv8ajrg4kfrd7cm9ij5z4m8444ph95-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/mp38kzkp94zkwmpd8n8123jw3pwqgxcv-python3.13-dbt-adapters-1.24.5 \
  /nix/store/lcz590x9sc1wzjxhnk64b14myrsj1g8g-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/x2czp78zzwd9xx0yjl2n2380i7cw3xxa-python3.13-dbt-protos-1.0.615 \
  /nix/store/a4if4a0jjhmackfan6y3a0m7n30gg2n7-python3.14-dbt-adapters-1.24.5 \
  /nix/store/8xaygz9dgg5bgalryxm16gqzv5k9pp0f-python3.13-dbt-common-1.39.0-unstable-2026-08-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhks4apy5v9xshz6x44hnmk8937md303-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/hx3zdy996ysi66ipfv37zzr282mcqama-python3.13-dbt-protos-1.0.615-dist \
  /nix/store/l2mbshcj8w3qvdni5acw4dzxmxc2qvmv-python3.14-dbt-adapters-1.24.5 \
  /nix/store/1nlk0si5n29nvig324aahz2a470shdcb-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/6hrkjd716mk9sjy3g2lmqrgiw3ygws5d-python3.13-dbt-protos-1.0.615 \
  /nix/store/56y42fp7m6j8i9hyx2gr0fvyln2khj1m-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/6bjflcgabnb39dinhymqaxil1q5yljn2-python3.13-dbt-adapters-1.24.5 \
  /nix/store/q413ia74yivd84611rnbp6zfykpi1y23-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/5z6kr87l0rkgfy5dvdn34g3rzkn8qvvl-python3.14-dbt-protos-1.0.615 \
  /nix/store/fmwanzl8zxz7h9l5d7cbyqlra8dq18v4-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/vpcrkk4h2h2qrfyz6jj4n1zngsj1ccm6-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/9ni3nzwap5lwpjhl36qfar7yd4pkm3b3-python3.14-dbt-protos-1.0.615-dist
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

  :white_check_mark: 6 packages built:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-protos
- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python314Packages.dbt-protos

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

  :white_check_mark: 6 packages built:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-protos
- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python314Packages.dbt-protos

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 6 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.dbt-protos
- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python314Packages.dbt-protos
