From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhanko-certvalidator: 0.31.4 -> 0.33.1
Date: Thu, 22 Oct 2026 21:01:37 +0000
Message-ID: <561974.c6351225011@nixpkgs.nixlore.dev>
In-Reply-To: <561974@nixpkgs.nixlore.dev>
References: <561974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561974#issuecomment-6351225011
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022210137.OeRyGH64UYXJI2PZBBD9npfldf-KU5QJ2y03RtYPy7w@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561974`
Commit: [`ba2c28edf9c74737fb865495c36a92c5035ca012`](https://github.com/NixOS/nixpkgs/commit/ba2c28edf9c74737fb865495c36a92c5035ca012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba2c28edf9c74737fb865495c36a92c5035ca012..pull/561974/head))
Merge: [`cbd98d0797e5a27c513ca9744db5039bfc84b371`](https://github.com/NixOS/nixpkgs/commit/cbd98d0797e5a27c513ca9744db5039bfc84b371)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39844276544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnkbzqhpi24msxlgdjamqapfjl30l82r-python3.14-pyhanko-certvalidator-0.32.1-dist \
  /nix/store/iq613yr1bk87bfz3kml7xk79mhzq748w-python3.13-pyhanko-certvalidator-0.32.1-dist \
  /nix/store/vjslmbkbjf8a6cv2107lg0svr8nwbnh2-python3.13-pyhanko-certvalidator-0.32.1 \
  /nix/store/kxv2mwx3qvm0rnfxij259siczpxwxsvj-python3.14-pyhanko-certvalidator-0.32.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5yvwzj05fd31cm8kdij5yl38y7y7sd8-python3.13-pyhanko-certvalidator-0.32.1-dist \
  /nix/store/gaacy0vs80sr5m060yygp1nd2v97wyn4-python3.14-pyhanko-certvalidator-0.32.1-dist \
  /nix/store/wgpp5m7phn4lwghp4r277drrf7j1j7bh-python3.13-pyhanko-certvalidator-0.32.1 \
  /nix/store/fcmxwx1p9lccgx0c4cvnd64mgy44kkr8-python3.14-pyhanko-certvalidator-0.32.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rszgmmi5ivhp86mn66vncb77akq6vbrn-python3.14-pyhanko-certvalidator-0.32.1-dist \
  /nix/store/v8950lgs7kpq6bckqbmrvbgsw9z9jqfk-python3.13-pyhanko-certvalidator-0.32.1 \
  /nix/store/njnmggzgj30s4a8yvb4k66avhn16zxp8-python3.14-pyhanko-certvalidator-0.32.1 \
  /nix/store/4bdpzslh890f1g4k60hl7rfjd76kmlr3-python3.13-pyhanko-certvalidator-0.32.1-dist
```
---
### `x86_64-linux`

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
