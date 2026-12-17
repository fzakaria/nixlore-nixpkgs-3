From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny{,-desktop}: 5.0.2 -> 5.0.3
Date: Thu, 17 Dec 2026 15:34:35 +0000
Message-ID: <603808.c7811150840@nixpkgs.nixlore.dev>
In-Reply-To: <603808@nixpkgs.nixlore.dev>
References: <603808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603808#issuecomment-7811150840
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603808 --tests`
Commit: [`1676778d4ce28886f39f90944cfd5d938f2c3a04`](https://github.com/NixOS/nixpkgs/commit/1676778d4ce28886f39f90944cfd5d938f2c3a04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1676778d4ce28886f39f90944cfd5d938f2c3a04..pull/603808/head))
Merge: [`dc62cdf753ea87b316d17a2970d1898426ef929b`](https://github.com/NixOS/nixpkgs/commit/dc62cdf753ea87b316d17a2970d1898426ef929b)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/50084118129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/n961gcl2xbg339vd929ljjhypn089i5q-cinny-unwrapped-5.0.3 \
  /nix/store/64mpl5gimfg3h6dipq06sw1ng00pjy1s-cinny-desktop-5.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/xf2c93kzdp0ydqr1rp0l7wl43fp7a07r-cinny-unwrapped-5.0.3 \
  /nix/store/i0vilprdjpy2ij9wswy0q7dnd8c2cgjm-cinny-desktop-5.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/rr1ypsiqbkacpap9s95ksjwnx036yhfv-cinny-unwrapped-5.0.3 \
  /nix/store/iq2dvr2kxws58y8f45rh92qkjwkvjp4m-cinny-desktop-5.0.3
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- cinny (cinny-unwrapped)
- cinny-desktop
