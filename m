From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gguf: 11707 -> 13551
Date: Fri, 30 Oct 2026 12:34:36 +0000
Message-ID: <579079.c6522965554@nixpkgs.nixlore.dev>
In-Reply-To: <579079@nixpkgs.nixlore.dev>
References: <579079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579079#issuecomment-6522965554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030123436.xOS_JR8sgqfb_GomOwQOxjF2O5lyoRYk5q5MkYFXJdo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579079`
Commit: [`7f958f4394178d73aa70e61b61fbe2c6def88e81`](https://github.com/NixOS/nixpkgs/commit/7f958f4394178d73aa70e61b61fbe2c6def88e81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f958f4394178d73aa70e61b61fbe2c6def88e81..pull/579079/head))
Merge: [`62aaa70ae714d5feeaebdbe398e47aeab45bb44e`](https://github.com/NixOS/nixpkgs/commit/62aaa70ae714d5feeaebdbe398e47aeab45bb44e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41044828530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypknncwq0hg1xmfh95pbgpnb4rd0mdfy-python3.13-gguf-11889-dist \
  /nix/store/cwdngzwbqfsc3w3yhns7aaa1x6ajjj9i-python3.13-gguf-11889 \
  /nix/store/252k2vzpz14v241ax4dw2pv1fs8xz18l-python3.14-gguf-11889 \
  /nix/store/61la96j947dpvz2cwlrnf1wa4zcf1znc-python3.14-gguf-11889-dist \
  /nix/store/vac3742jdbd2jcg6lsh9jinag3cq5cf8-python3.14-gguf-11889-dist \
  /nix/store/w582q682n9qbvzaz1dyv9lndfqks629y-python3.14-gguf-11889
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0b4j7qfa2v1vndbq04h8na4l7bgxx4hv-python3.13-gguf-11889-dist \
  /nix/store/ibggkpw5xm4i8irddcmpk03z5x09599k-python3.14-gguf-11889-dist \
  /nix/store/8yv0b6wf5jf2nfv22m901k9vfv1g51hg-python3.14-gguf-11889-dist \
  /nix/store/9sf3nm8qyxy6y5fxv7rc88wi9b2p2y6m-python3.13-gguf-11889 \
  /nix/store/c478sxxgxa7p8zz8d8vwzmynrjslxk0d-python3.14-gguf-11889 \
  /nix/store/si5ngdqiaah1r22x86cgzr1zghbnf1pn-python3.14-gguf-11889
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/avx5m89gas45ldzy8pxiyx8f0nikkyn6-python3.14-gguf-11889 \
  /nix/store/nvmddb15slyw6j6yg8f8w5471yvxq8md-python3.14-gguf-11889 \
  /nix/store/9y8azsvl1nan73m1sx0kfckhz5r1i5sv-python3.14-gguf-11889-dist \
  /nix/store/8qiz2dyxwl17vhgbhmrm2nscycp7kafw-python3.13-gguf-11889 \
  /nix/store/42ciscf360biiw3224f5nb3h6kahkflk-python3.13-gguf-11889-dist \
  /nix/store/3q3g8k5yw403gkw418k9si7a22k71avw-python3.14-gguf-11889-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 3 packages built:

- gguf
- python314Packages.gguf
- python313Packages.gguf

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.tinygrad
- python313Packages.tinygrad

  :white_check_mark: 3 packages built:

- gguf
- python314Packages.gguf
- python313Packages.gguf

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 3 packages built:

- gguf
- python313Packages.gguf
- python314Packages.gguf
