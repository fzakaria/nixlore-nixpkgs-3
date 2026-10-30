From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybalboa: 1.1.3 -> 1.3.0
Date: Fri, 30 Oct 2026 19:22:06 +0000
Message-ID: <561229.c6531616065@nixpkgs.nixlore.dev>
In-Reply-To: <561229@nixpkgs.nixlore.dev>
References: <561229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561229#issuecomment-6531616065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030192206.KUJV68YBaXR2wVC51R5Q82iLjVFZWosGJf9_A3FgyAs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 561229`
Commit: [`990bff42211cc90770c9ad48dfe33148b314d076`](https://github.com/NixOS/nixpkgs/commit/990bff42211cc90770c9ad48dfe33148b314d076) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/990bff42211cc90770c9ad48dfe33148b314d076..pull/561229/head))
Merge: [`344433bb5c1a7b99746a696e9c5b76db8112f181`](https://github.com/NixOS/nixpkgs/commit/344433bb5c1a7b99746a696e9c5b76db8112f181)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41113407790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0ya93nfr1nim9382lsirb0mc2nch5rf-python3.14-pybalboa-1.1.5b1-dist \
  /nix/store/0hl9sv75yv74c9hskcyplfgjgsmdzlwf-python3.13-pybalboa-1.1.5b1-dist \
  /nix/store/fq64j1d78xkvaqxngjafr1ig66glmyjd-python3.13-pybalboa-1.1.5b1 \
  /nix/store/38y6xfli6nhcl2v2p1gamc7bd0plfk1q-python3.14-pybalboa-1.1.5b1 \
  /nix/store/xh5dv6xbkg0s0isiqlc379z95np8282b-homeassistant-test-balboa-2026.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hiwacz62ia4xm94dkjjrdbd8d7r4jfj9-python3.14-pybalboa-1.1.5b1 \
  /nix/store/ha2vs6pjvxxqbk193fkyrbj2s135ha1m-homeassistant-test-balboa-2026.10.4 \
  /nix/store/5nab7nhpj8msyc9fl20d5m9p3vjjyliv-python3.13-pybalboa-1.1.5b1-dist \
  /nix/store/2cipxhwpjl831j87xlfbqkm8jnsyv8a3-python3.13-pybalboa-1.1.5b1 \
  /nix/store/vaiy863385ii7z801rrd63vnvmk5lnxr-python3.14-pybalboa-1.1.5b1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pybalboa
- python314Packages.pybalboa
- tests.home-assistant-components.balboa

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pybalboa
- python313Packages.pybalboa
- tests.home-assistant-components.balboa

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pybalboa
- python314Packages.pybalboa
