From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-docutils: 0.22.3.20260724 -> 0.23.2.20261219
Date: Wed, 11 Nov 2026 15:07:45 +0000
Message-ID: <546322.c6799429010@nixpkgs.nixlore.dev>
In-Reply-To: <546322@nixpkgs.nixlore.dev>
References: <546322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546322#issuecomment-6799429010
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111150745.DDH2A1KgtDy831Gfox8tUNUiH5G5goF6Wcw9Z0MxWZA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 546322`
Commit: [`de59b1a4926b6bc6cca5f1f16c6fba05316cc81f`](https://github.com/NixOS/nixpkgs/commit/de59b1a4926b6bc6cca5f1f16c6fba05316cc81f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de59b1a4926b6bc6cca5f1f16c6fba05316cc81f..pull/546322/head))
Merge: [`2d3f32b8c10c034d8053a0ddb75c250896cd8bce`](https://github.com/NixOS/nixpkgs/commit/2d3f32b8c10c034d8053a0ddb75c250896cd8bce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43042386361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ky9z4kldp74iprbjwzxfpjwwl9nbrn42-python3.13-sphinx-gallery-0.21.0 \
  /nix/store/6042n8jfbswnphrnrrv0jazfdnqsn20a-python3.13-sphinx-gallery-0.21.0-dist \
  /nix/store/qnsh2rgi7wsvmwj8sw4lwsz4zynjlm6q-python3.14-types-docutils-0.23.0.20261107-dist \
  /nix/store/fczm6xip0kcq1say6mhwb3qp98zg0nkm-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/zn6x2d1q9fggwmfasbwbxx05vc5d1fin-python3.13-types-docutils-0.23.0.20261107-dist \
  /nix/store/2g14zicfcaxzc4v2a5669haavjlzrbik-docstrfmt-2.2.1-dist \
  /nix/store/jrrhpsbf00ak1pxkcq2c5l07adm8rncw-docstrfmt-2.2.1 \
  /nix/store/cl6c36ldfa092w2mjh97a2asfcx43q11-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/a8wdk9azgjwri61rwxk2b4xji35bwjya-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/wlq3x6lmha8miw6cqcdsrp4cky65znzj-python3.13-types-docutils-0.23.0.20261107 \
  /nix/store/8m2l1763l88q9jxbdf2l7rp122c7jycv-python3.14-types-docutils-0.23.0.20261107 \
  /nix/store/g6aihaiq21i7c44lx3rrnn0kf3lbmxwb-python3.14-sphinx-gallery-0.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bpyb5czms50izzz85883hz776rhs6b6-python3.13-sphinx-gallery-0.21.0-dist \
  /nix/store/x0ydjj7jmr2mvqi3jis62h6g32gmhdcj-python3.14-types-docutils-0.23.0.20261107-dist \
  /nix/store/60qcgfyjqw2n84nndlh5v2nhs99l1fq1-python3.13-sphinx-gallery-0.21.0 \
  /nix/store/dp8bq38zdmxpvsg67vghjmkrxbpdp880-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/fcq6ym6b2xnvjlnakdr4d7i69im666mj-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/idsqvp7q27r5yxrxzsp5n7j9a7j4v7fz-docstrfmt-2.2.1-dist \
  /nix/store/fr8kn3c3ry1f70cbq4p0yaa8ix8bwydb-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/kx8g9cfyb71vwcnidy5iilxrah9c6pcf-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/xq6igx8k1k6bh6z04zn26l3w7wazcp70-python3.14-types-docutils-0.23.0.20261107 \
  /nix/store/hjclb9ly6msbqjv10v92gdkjlpfycsrw-python3.13-types-docutils-0.23.0.20261107-dist \
  /nix/store/rkymjcknpdkqp1ch7793vh8qkhw06izi-docstrfmt-2.2.1 \
  /nix/store/kxj25m3dnhnpn2p7p4wrjszhqvx79g2j-python3.13-types-docutils-0.23.0.20261107
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3giv6zngpxk1ydp3pyv0lnh3xqs51hp9-python3.14-types-docutils-0.23.0.20261107 \
  /nix/store/8zm0b9dbg203iqh6ni8sxy6x2cm4499s-python3.13-types-docutils-0.23.0.20261107 \
  /nix/store/ymyb4d6hjiriqbdjqj5b4zrnk3afjwkn-python3.14-types-docutils-0.23.0.20261107-dist \
  /nix/store/650nlzpq2kpxydm129f8f158hycf2v49-python3.13-types-docutils-0.23.0.20261107-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.types-docutils
- docstrfmt
- python314Packages.types-docutils
- python313Packages.sphinx-gallery
- sphinx-gallery
- python314Packages.sphinx-gallery

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.types-docutils
- docstrfmt
- python314Packages.types-docutils
- python313Packages.sphinx-gallery
- sphinx-gallery
- python314Packages.sphinx-gallery

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- docstrfmt
- python313Packages.sphinx-gallery
- python314Packages.sphinx-gallery
- sphinx-gallery

  :white_check_mark: 2 packages built:

- python313Packages.types-docutils
- python314Packages.types-docutils
