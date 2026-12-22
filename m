From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optiland: 0.6.3 -> 0.7.0
Date: Tue, 22 Dec 2026 18:12:24 +0000
Message-ID: <605253.c7962252929@nixpkgs.nixlore.dev>
In-Reply-To: <605253@nixpkgs.nixlore.dev>
References: <605253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605253#issuecomment-7962252929
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605253`
Commit: [`52692a4f3226300d33f860c32281a00c4f1e898e`](https://github.com/NixOS/nixpkgs/commit/52692a4f3226300d33f860c32281a00c4f1e898e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52692a4f3226300d33f860c32281a00c4f1e898e..pull/605253/head))
Merge: [`6191bc395506fb116e1cef61a7e0b8fbfc64b3f0`](https://github.com/NixOS/nixpkgs/commit/6191bc395506fb116e1cef61a7e0b8fbfc64b3f0)

Triggered by @doronbehar (10998835)
Logs: https://github.com/doronbehar/nixpkgs-review-gha/actions/runs/51064339657/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/993zrv8qaxd7z9mi28sxmcvlikci6brh-python3.14-optiland-0.7.0 \
  /nix/store/3kz2i9whvlyg46b10ix9g4r30szmdpsq-python3.13-optiland-0.7.0 \
  /nix/store/a6c98n70jh84c4zs59lsa0rsnzdixk0i-optiland-python-env-0.7.0 \
  /nix/store/898s6ha44xzzxa606ww66mw774839fnw-python3.14-optiland-0.7.0-dist \
  /nix/store/fqarsqmj0wrb842k64x55y6pbr42n4fi-python3.13-optiland-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/9j72rp7nkjpndf31imlalnvvr6fng4xi-python3.14-optiland-0.7.0-dist \
  /nix/store/rqni5rh00d2z1i82rg19j53gm749jal3-optiland-python-env-0.7.0 \
  /nix/store/xlc4qbgb425b7643k5zin3ixdiip73r5-python3.13-optiland-0.7.0-dist \
  /nix/store/9bvx6q7kzzcsjgjplai0vg61d9nr6rcw-python3.14-optiland-0.7.0 \
  /nix/store/rk0l0174c7s920k80civx3zv6dmx0w0i-python3.13-optiland-0.7.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python314Packages.optiland
- python313Packages.optiland
- optiland

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python314Packages.optiland
- python313Packages.optiland
- optiland
