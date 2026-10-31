From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.huey: 2.6.0 -> 3.5.5
Date: Sat, 31 Oct 2026 08:22:48 +0000
Message-ID: <510813.c6541102230@nixpkgs.nixlore.dev>
In-Reply-To: <510813@nixpkgs.nixlore.dev>
References: <510813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510813#issuecomment-6541102230
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031082248.cK3Afh7D9W-TCrooMNGvtBNJ675fXd00FmKzaiXnU1I@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 510813`
Commit: [`b56360c84ddbd355dd1a05b20cef32e25a8981c2`](https://github.com/NixOS/nixpkgs/commit/b56360c84ddbd355dd1a05b20cef32e25a8981c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b56360c84ddbd355dd1a05b20cef32e25a8981c2..pull/510813/head))
Merge: [`22b411c01fd725e387571df5e6626ec3ca6937be`](https://github.com/NixOS/nixpkgs/commit/22b411c01fd725e387571df5e6626ec3ca6937be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41178673150/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7kqsmjak0xwryasfiwxkvb6fk4mf3l55-linkding-1.47.0-dist \
  /nix/store/jvbpxg781si3h3h0i36j99i29qv4yras-linkding-1.47.0 \
  /nix/store/81idl3fi72l717ap6b9cg35g5aqh39cq-python3.13-mlflow-3.17.1-dist \
  /nix/store/q3k7cm39jqzn5b1rhsybd4ahsljzlw4r-python3.14-huey-3.4.0-dist \
  /nix/store/bqbizm3b53nh4dikxnw9605549zgi5v3-python3.14-pdfding-1.14.1 \
  /nix/store/89sh5bn2qfsr6jz7x5blv3ymxix75j7q-python3.13-mmengine-0.10.7 \
  /nix/store/kpllh3mkp62yyha60x1a40ambm2wzlpm-python3.14-mlflow-3.17.1-dist \
  /nix/store/9w56j77mvazp0bbaqqdw0b5rsd2jwxwp-python3.13-huey-3.4.0-dist \
  /nix/store/z6h4c023xgd315zv4qr2q061b8rnchk5-python3.14-mmengine-0.10.7 \
  /nix/store/fh61y9j62laxakpf0bcd0cbxl8bwaipj-python3.14-huey-3.4.0 \
  /nix/store/zm8zfm082zvfaiqp6ws6f1hci2d4c7wp-python3.13-mlflow-3.17.1 \
  /nix/store/49aw7gwgswcmnd0ric1k66hjnhasb8a7-python3.14-mmengine-0.10.7-dist \
  /nix/store/jnvv95gl0wll4lk6c729c8bwcxzng0vc-python3.13-huey-3.4.0 \
  /nix/store/vb6m0qh6cacy3gbxdvl7cny6zsngjx4s-python3.14-mlflow-3.17.1 \
  /nix/store/v7zd218hh6aapipzshi6xwxxs5v4i4hi-python3.14-mlflow-3.17.1-dist \
  /nix/store/ch6qhxm2g7853iqhab7lhp2lmrhijj61-python3.13-mmengine-0.10.7-dist \
  /nix/store/f7k4wsdna9hak89ppw8wpyhzm1alr21f-python3.14-pdfding-1.14.1-dist \
  /nix/store/kxh6z2hcgcaqaz2f2lg79qbdm7672q5r-python3.14-mlflow-3.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1rvy8w3149faavks5ccgjwbcal72rn2-python3.14-mlflow-3.17.1-dist \
  /nix/store/a8hf4c1899p1c3dqxm6pgg425ljzzn5b-python3.13-mmengine-0.10.7 \
  /nix/store/2swjsnm0sarh4aajf35cg9fyrpq5b0h8-python3.14-mmengine-0.10.7-dist \
  /nix/store/hhkfg021lhn1kpmvlr1mvk7alylxdn53-python3.14-mlflow-3.17.1 \
  /nix/store/dyd1aa0pcpp8sjyr6mn87f9jhjdwbf1q-python3.14-mlflow-3.17.1 \
  /nix/store/j21h3w9vmk3iy1paqaq633vaaysqp3gc-linkding-1.47.0-dist \
  /nix/store/pnmh20f4ryj47msyc57191b9ccs5gwwb-python3.14-pdfding-1.14.1-dist \
  /nix/store/qrdxcfwbif4rcgi4zazg63433swhm2pw-python3.13-mmengine-0.10.7-dist \
  /nix/store/4iqzjbv1rmkih6f5f2ah8smqyraycdc2-python3.13-mlflow-3.17.1 \
  /nix/store/a7q9qhvz2zmkbja1wya11dqgjldfqp96-python3.14-pdfding-1.14.1 \
  /nix/store/m7n9yy8ag09zcl9xch2pxqad4gypxx8h-python3.14-mmengine-0.10.7 \
  /nix/store/aqzq37iys1pkjnp4bxdbp13f79iqh4b8-python3.13-mlflow-3.17.1-dist \
  /nix/store/q03gr4lqwsbb9laypxg4x3kvlzcpjdqw-linkding-1.47.0 \
  /nix/store/yq6wg9mwb6cgcys6jph9zrf8vry583jf-python3.13-huey-3.4.0 \
  /nix/store/wzzn6m8h5ql60dr0vxqyvmcvjga32qqx-python3.14-huey-3.4.0 \
  /nix/store/pl7r1crwxaxf210105ghdlmd2iymc6hs-python3.14-huey-3.4.0-dist \
  /nix/store/268rj8kdxv95liq3i0hqrawdvqqlj0v3-python3.14-mlflow-3.17.1-dist \
  /nix/store/rc2g2c6970sb027ib0pwb2q0jrwszd2c-python3.13-huey-3.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czahrj9bdlkd4763vxi6z4rcavghw169-python3.14-mmengine-0.10.7-dist \
  /nix/store/jvs63myac17g3qr4qcl0fm3nbkznsw1p-python3.13-mmengine-0.10.7-dist \
  /nix/store/cpmwrv23xc2sy6mfqsnkk1ifpn06m3nh-python3.13-mmengine-0.10.7 \
  /nix/store/ipgmvgpsmb99szr5acq8nxw5hvrf9xwj-python3.14-huey-3.4.0-dist \
  /nix/store/zpl5w5nl8qfn2cbr5b4rc8s0vd9amlml-python3.14-pdfding-1.14.1 \
  /nix/store/zndq5gbakycc67050xq843awpa087zqj-python3.13-mlflow-3.17.1-dist \
  /nix/store/r2yj8mp60wkzv5bfjn5aif437lfylkhj-python3.14-huey-3.4.0 \
  /nix/store/b06hw7cf4nx7fkqibg675hcmvfqnnsjy-python3.14-mlflow-3.17.1-dist \
  /nix/store/psld001rgnipgdwsqmhkfq8ll0wcr1n8-python3.14-mlflow-3.17.1 \
  /nix/store/10fhcxanf0gb3j8b4ynqcbz1f2zhvkpv-python3.13-huey-3.4.0-dist \
  /nix/store/399xzfhw5qg2fqsyfahv14ahg33kx799-python3.14-pdfding-1.14.1-dist \
  /nix/store/j4il08jdwd7zqqr5nqvwglrxz1736ggr-python3.13-mlflow-3.17.1 \
  /nix/store/px8a4yrk1p8bhs0pkx4k282qsy1h4s10-python3.14-mlflow-3.17.1-dist \
  /nix/store/h94sd9b1614sgqf09705l8q2hbf5x94f-python3.14-mmengine-0.10.7 \
  /nix/store/pkqd7b8rdw2f1lasd11h96gd65y6f6pa-python3.14-mlflow-3.17.1 \
  /nix/store/7hgwcing4whggs3836zg81aqwy2p70z8-python3.13-huey-3.4.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 9 packages built:

- linkding
- python313Packages.huey
- pdfding
- python313Packages.mlflow
- mlflow-server
- python314Packages.huey
- python314Packages.mlflow
- python313Packages.mmengine
- python314Packages.mmengine

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 9 packages built:

- linkding
- python313Packages.huey
- pdfding
- mlflow-server
- python313Packages.mlflow
- python314Packages.huey
- python314Packages.mlflow
- python313Packages.mmengine
- python314Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 8 packages built:

- mlflow-server
- pdfding
- python313Packages.huey
- python313Packages.mlflow
- python313Packages.mmengine
- python314Packages.huey
- python314Packages.mlflow
- python314Packages.mmengine
