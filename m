From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peewee_3: 3.19.0 -> 4.5.4
Date: Tue, 20 Oct 2026 01:47:05 +0000
Message-ID: <575238.c6281405140@nixpkgs.nixlore.dev>
In-Reply-To: <575238@nixpkgs.nixlore.dev>
References: <575238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575238#issuecomment-6281405140
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020014705.IYXqm7MYlJrdFg4EDLoFFBAKfA7t44zCO5XBHdm-YTc@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575238`
Commit: [`a4162282ca27a4d34e69b8d9f737566e5800f9a4`](https://github.com/NixOS/nixpkgs/commit/a4162282ca27a4d34e69b8d9f737566e5800f9a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4162282ca27a4d34e69b8d9f737566e5800f9a4..pull/575238/head))
Merge: [`3bc0d9c951a943001468e16d85e6d08b2c674e52`](https://github.com/NixOS/nixpkgs/commit/3bc0d9c951a943001468e16d85e6d08b2c674e52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39347606866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xznsdl6c0f0vqi7j6ki43nv7q2py02xy-python3.14-peewee-4.5.3-dist \
  /nix/store/70i8hwmf9lqc54ail512cvayi9ygcm5k-python3.13-peewee-4.5.3-dist \
  /nix/store/1bgx8551ccabnvjvxlqni59f4sm5awnr-python3.14-peewee-4.5.3 \
  /nix/store/2l22s3mq6ic6avr93jpxw6blxds0wigq-python3.13-peewee-4.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwqm939rmbz5x7xmh81x72hbiwpiy6vf-python3.13-peewee-4.5.3-dist \
  /nix/store/7aqlqc6xxbmhhb24k0hl5ajr8zbiwjw4-python3.14-peewee-4.5.3-dist \
  /nix/store/j5zkv8v0hnmxjr8q2ip5dri4fx1sm082-python3.14-peewee-4.5.3 \
  /nix/store/lzsilmxbn5jbr403sc3vi8rvib5ksc4c-python3.13-peewee-4.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwdhpmysilisjg2dragx7qa23hr2ww59-python3.14-peewee-4.5.3-dist \
  /nix/store/4lgjw18ikcvi53pdhbbwb8jixksnnb5r-python3.13-peewee-4.5.3-dist \
  /nix/store/mqn0gjm279xmmsc1mqahp4ljgpvcmfsg-python3.13-peewee-4.5.3 \
  /nix/store/vf2wdw15278acnbd49pn6i1nywiihcqn-python3.14-peewee-4.5.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- frigate

  :white_check_mark: 2 packages built:

- python314Packages.peewee_3
- python313Packages.peewee_3

---
### `aarch64-linux`

  :x: 1 package failed to build:

- frigate

  :white_check_mark: 2 packages built:

- python314Packages.peewee_3
- python313Packages.peewee_3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.peewee_3
- python314Packages.peewee_3
