From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhanko-certvalidator: 0.31.4 -> 0.33.1
Date: Sun, 25 Oct 2026 06:33:57 +0000
Message-ID: <561974.c6394431407@nixpkgs.nixlore.dev>
In-Reply-To: <561974@nixpkgs.nixlore.dev>
References: <561974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561974#issuecomment-6394431407
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025063357.n2EBw-cUrKgcCnxpMbpDLfl1yr6Lr-oM5k5bP7SXgII@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561974`
Commit: [`03c49c98c8009e32ce3c0966d1b7615d16e14367`](https://github.com/NixOS/nixpkgs/commit/03c49c98c8009e32ce3c0966d1b7615d16e14367) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03c49c98c8009e32ce3c0966d1b7615d16e14367..pull/561974/head))
Merge: [`13c7277768740d44f13242633dbb019dc108ad5c`](https://github.com/NixOS/nixpkgs/commit/13c7277768740d44f13242633dbb019dc108ad5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40166165055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7d0r2b8b75w2lk0m3436c22f943jkfs-python3.14-pyhanko-certvalidator-0.33.0-dist \
  /nix/store/cy7sjca828al7x3zdz87np3bz4y6ariy-python3.13-pyhanko-certvalidator-0.33.0-dist \
  /nix/store/3846v65ng0w8g7sivbsx1p84c3gi0p1l-python3.13-pyhanko-certvalidator-0.33.0 \
  /nix/store/w3d8iv0c61gxsi2j8cq4f9ia2b3walm0-python3.14-pyhanko-certvalidator-0.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f74k55cca7vnzmb73nnrsd2w01lq02q1-python3.13-pyhanko-certvalidator-0.33.0-dist \
  /nix/store/iq162aqlakg25vqkzcgw0z80m53lpq8r-python3.14-pyhanko-certvalidator-0.33.0-dist \
  /nix/store/vdix8yi7v6f2hbsa43qndgpwqga4hk1k-python3.13-pyhanko-certvalidator-0.33.0 \
  /nix/store/db6q758z1avmplq4dcmpw74dbx302z65-python3.14-pyhanko-certvalidator-0.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nidmnhzgw790603qnxy9012vf9h5g043-python3.14-pyhanko-certvalidator-0.33.0-dist \
  /nix/store/hgzcsz9xfn2m0gpzi436vpr6wyqdwgg9-python3.13-pyhanko-certvalidator-0.33.0 \
  /nix/store/44n4gnbrbsd88f0chyd3x6kww00drhif-python3.14-pyhanko-certvalidator-0.33.0 \
  /nix/store/l0hxw0d8x5mbpwzspl0l3b39bylyss3n-python3.13-pyhanko-certvalidator-0.33.0-dist
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python313Packages.certomancer
- python313Packages.pyhanko
- pyhanko-cli
- python314Packages.certomancer
- python314Packages.pyhanko
- python313Packages.xhtml2pdf
- python314Packages.xhtml2pdf
- maigret
- sasview

  :white_check_mark: 2 packages built:

- python313Packages.pyhanko-certvalidator
- python314Packages.pyhanko-certvalidator

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- python313Packages.certomancer
- pyhanko-cli
- python313Packages.pyhanko
- python313Packages.xhtml2pdf
- python314Packages.pyhanko
- python314Packages.certomancer
- python314Packages.xhtml2pdf
- maigret
- sasview

  :white_check_mark: 2 packages built:

- python313Packages.pyhanko-certvalidator
- python314Packages.pyhanko-certvalidator

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.certomancer
- python314Packages.certomancer

  :white_check_mark: 2 packages built:

- python313Packages.pyhanko-certvalidator
- python314Packages.pyhanko-certvalidator
