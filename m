From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nct6687d: 0-unstable-2026-08-15 -> 0-unstable-2026-12-22
Date: Mon, 02 Nov 2026 11:29:06 +0000
Message-ID: <560699.c6576016728@nixpkgs.nixlore.dev>
In-Reply-To: <560699@nixpkgs.nixlore.dev>
References: <560699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560699#issuecomment-6576016728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102112906.UkzFyjsgwd9LJ9o5DESuZmkCit7RJHT5zyk17BnYRGA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560699`
Commit: [`54fa146df7d0c51bf8b13fd09a68673d3aea1c98`](https://github.com/NixOS/nixpkgs/commit/54fa146df7d0c51bf8b13fd09a68673d3aea1c98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54fa146df7d0c51bf8b13fd09a68673d3aea1c98..pull/560699/head))
Merge: [`27c536f1d48f466ac6419df343a2f956c3e4666e`](https://github.com/NixOS/nixpkgs/commit/27c536f1d48f466ac6419df343a2f956c3e4666e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424195396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9z6y9hc05ngs4flsmq269vlmdh0w4pwp-nct6687d-0-unstable-2026-10-19 \
  /nix/store/y22w41jjix7dyl1jbvrzpijrw9yp7fkb-nct6687d-0-unstable-2026-10-19 \
  /nix/store/i2y4ps1sn6izv7yil3zk4gq7hb4g7xnv-nct6687d-0-unstable-2026-10-19 \
  /nix/store/fdamzvs9019f3jhwr77yx1jj9l1by7r3-nct6687d-0-unstable-2026-10-19 \
  /nix/store/5450jr2vakr7cjdvj903wk61viasranj-nct6687d-0-unstable-2026-10-19 \
  /nix/store/iaf4axk6932j0pa7yg20szqm05gcia66-nct6687d-0-unstable-2026-10-19 \
  /nix/store/pw1pf598xan0bm1nk5rccgclqlh2vnfy-nct6687d-0-unstable-2026-10-19 \
  /nix/store/wcfs7zdykjrrq34si5kzz0pwpmlykqp2-nct6687d-0-unstable-2026-10-19 \
  /nix/store/cj70n8c4kvz5g2d51x6972i914j0yzpq-nct6687d-0-unstable-2026-10-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4x44jc5pygk0bqkfwngkcw5ivjdbq71-nct6687d-0-unstable-2026-10-19 \
  /nix/store/965gni67wsfmbpkm8cd1gww5ifk1vvvf-nct6687d-0-unstable-2026-10-19 \
  /nix/store/fyqiwpgr3iwxhwm60p7dmgdbwkid81wv-nct6687d-0-unstable-2026-10-19 \
  /nix/store/lg1d7gzw7vlqp5424fksm6qm8y638myv-nct6687d-0-unstable-2026-10-19 \
  /nix/store/416wrs1b5hdqh2jhvxxw4cdpc36p69g2-nct6687d-0-unstable-2026-10-19 \
  /nix/store/ml7x6zm54pxpwpkq9g6qjnpk6wjrpbcv-nct6687d-0-unstable-2026-10-19
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_12.nct6687d
- linuxKernel.packages.linux_6_6.nct6687d
- linuxKernel.packages.linux_6_1.nct6687d
- linuxKernel.packages.linux_7_2.nct6687d
- linuxPackages.nct6687d (linuxKernel.packages.linux_6_18.nct6687d)
- linuxPackages_latest.nct6687d (linuxKernel.packages.linux_7_3.nct6687d)
- linuxPackages_xanmod_latest.nct6687d (linuxKernel.packages.linux_xanmod_latest.nct6687d, linuxPackages_xanmod_stable.nct6687d)
- linuxPackages_xanmod.nct6687d (linuxKernel.packages.linux_xanmod.nct6687d)
- linuxPackages_zen.nct6687d (linuxKernel.packages.linux_zen.nct6687d)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_6_12.nct6687d
- linuxKernel.packages.linux_6_1.nct6687d
- linuxPackages.nct6687d (linuxKernel.packages.linux_6_18.nct6687d)
- linuxKernel.packages.linux_7_2.nct6687d
- linuxKernel.packages.linux_6_6.nct6687d
- linuxPackages_latest.nct6687d (linuxKernel.packages.linux_7_3.nct6687d)
