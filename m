From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.besen: 0.6.1 -> 0.9.0
Date: Mon, 19 Oct 2026 22:18:11 +0000
Message-ID: <575547.c6278603423@nixpkgs.nixlore.dev>
In-Reply-To: <575547@nixpkgs.nixlore.dev>
References: <575547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575547#issuecomment-6278603423
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019221811.B1sKUCfemdErmAqTw8naEQbTgNvX-fMQ0Ck5HYW4scA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ebb873b`](https://github.com/Defelo/nixpkgs-review-gha/commit/ebb873b555f990c1b2fc62003aaa9a218712efac))

Command: `nixpkgs-review pr 575547`
Commit: [`480991054698ab023d72c1d2f3fa004074ab4655`](https://github.com/NixOS/nixpkgs/commit/480991054698ab023d72c1d2f3fa004074ab4655) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/480991054698ab023d72c1d2f3fa004074ab4655..pull/575547/head))
Merge: [`5c535e3242d77a8121ccfd08e9d8b3faeea6d5a8`](https://github.com/NixOS/nixpkgs/commit/5c535e3242d77a8121ccfd08e9d8b3faeea6d5a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39333278468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8a0wp95kmmhs8zir8slxcnx526f7lh7s-python3.14-besen-0.4.8-dist \
  /nix/store/gwk79y704x1fb8w6pi0yq2kxygm0xb83-python3.14-besen-0.4.8 \
  /nix/store/4sgfslbr384sllsf2b3c8pfqhniwzy8d-python3.13-besen-0.4.8 \
  /nix/store/fz4kv3171nms1c8l26axfvi0dqqngwf5-python3.13-besen-0.4.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kbp9k5agyp18limilr3isfql7s6nv56g-python3.14-besen-0.4.8-dist \
  /nix/store/4pqvfvbxx296cwy3jv42nand9qvx7gnf-python3.13-besen-0.4.8 \
  /nix/store/gfd06aiicwc6grdcnmrlm06i8lipbmyx-python3.13-besen-0.4.8-dist \
  /nix/store/dzv3r8x8251i16jbjw2glqj34pqcr4f2-python3.14-besen-0.4.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rcgx4phl76vnvp0c726rq7hg6ndl0sjm-python3.13-besen-0.4.8 \
  /nix/store/08snp3h4wbl24b88jp6br116cvg4dqgv-python3.14-besen-0.4.8-dist \
  /nix/store/x8jq8b5wc1vr30kw14z7zv5z29lr6660-python3.14-besen-0.4.8 \
  /nix/store/hnk7y16f0qnr63lrwlwihjgc4hs1cy37-python3.13-besen-0.4.8-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.besen

  :white_check_mark: 2 packages built:

- python313Packages.besen
- python314Packages.besen

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.besen

  :white_check_mark: 2 packages built:

- python313Packages.besen
- python314Packages.besen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.besen
- python314Packages.besen
