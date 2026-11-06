From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.allure-python-commons: 2.16.0 -> 2.17.0
Date: Fri, 06 Nov 2026 01:31:53 +0000
Message-ID: <583744.c6674302280@nixpkgs.nixlore.dev>
In-Reply-To: <583744@nixpkgs.nixlore.dev>
References: <583744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583744#issuecomment-6674302280
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106013153.4JGHB_BR4Ben3LPvhNWMsbdu9Ubwv5VFeE8nZfYNXY0@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583744`
Commit: [`0221865362db7473b61f3a377b1d9ca61ee2c99b`](https://github.com/NixOS/nixpkgs/commit/0221865362db7473b61f3a377b1d9ca61ee2c99b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0221865362db7473b61f3a377b1d9ca61ee2c99b..pull/583744/head))
Merge: [`5868dac83cdeaf111edf81ca12232f8a0e74866c`](https://github.com/NixOS/nixpkgs/commit/5868dac83cdeaf111edf81ca12232f8a0e74866c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143613677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wkav98wsb40g3fj844l4kfd52zqshimv-python3.13-allure-python-commons-2.16.2-dist \
  /nix/store/qx6pjjz90wnf65lfky9l229ns6wbj9yj-python3.13-allure-python-commons-2.16.2 \
  /nix/store/adwy71sjc6dxy4bnkb6p8q574syw46yl-python3.14-allure-python-commons-2.16.2 \
  /nix/store/kw9l5k0vxh6c4n7m50008ldvpslrjbn8-python3.14-allure-python-commons-2.16.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxf4ba0x7spflf5qdpgdvd246ik560bj-python3.13-allure-python-commons-2.16.2-dist \
  /nix/store/m5ivpdfzqqh9ybymblfbwp904nnsr3ij-python3.13-allure-python-commons-2.16.2 \
  /nix/store/v48ki63lrxmi56h9qq4yrvs0qv70s4hb-python3.14-allure-python-commons-2.16.2 \
  /nix/store/vy48pi1rz3v9xkhyrxxhcdk6k8grhds1-python3.14-allure-python-commons-2.16.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3vq0mj3f7i1qs22lzqsdld5p4lsvgqx-python3.14-allure-python-commons-2.16.2 \
  /nix/store/vqnsqqh5qvd96dbj4wi2bissdk0bzw7w-python3.13-allure-python-commons-2.16.2-dist \
  /nix/store/hq081wpz3k23qp41x4hbg7fd0ylz6gbc-python3.13-allure-python-commons-2.16.2 \
  /nix/store/j3khfhlfkdsdpp09mv8l8m5bd5202ysd-python3.14-allure-python-commons-2.16.2-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.allure-pytest
- python314Packages.allure-pytest
- python314Packages.allure-behave
- python313Packages.allure-behave

  :white_check_mark: 2 packages built:

- python313Packages.allure-python-commons
- python314Packages.allure-python-commons

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.allure-pytest
- python314Packages.allure-pytest
- python314Packages.allure-behave
- python313Packages.allure-behave

  :white_check_mark: 2 packages built:

- python313Packages.allure-python-commons
- python314Packages.allure-python-commons

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.allure-behave
- python313Packages.allure-pytest
- python314Packages.allure-behave
- python314Packages.allure-pytest

  :white_check_mark: 2 packages built:

- python313Packages.allure-python-commons
- python314Packages.allure-python-commons
