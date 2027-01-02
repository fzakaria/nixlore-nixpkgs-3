From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modsecurity-crs: 3.3.4 -> 4.32.0
Date: Sat, 02 Jan 2027 06:28:34 +0000
Message-ID: <592450.c8300827611@nixpkgs.nixlore.dev>
In-Reply-To: <592450@nixpkgs.nixlore.dev>
References: <592450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592450#issuecomment-8300827611
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 592450 --tests`
Commit: [`e56b611a49c395ea014cf11a485d25df5d530f1c`](https://github.com/NixOS/nixpkgs/commit/e56b611a49c395ea014cf11a485d25df5d530f1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e56b611a49c395ea014cf11a485d25df5d530f1c..pull/592450/head))
Merge: [`da6537c5925ff4cb269a391dc76b0abd890ebad5`](https://github.com/NixOS/nixpkgs/commit/da6537c5925ff4cb269a391dc76b0abd890ebad5)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/53259338783/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/xn25lb8a39dcskzq63hwxay06wvsxsqp-modsecurity-crs-4.32.0 \
  /nix/store/kikm1asv6za08g2z12lcf71cahis0vd5-libmodsecurity-3.0.17-dev \
  /nix/store/9bsp2k46f3689sdlhya1bj2gf3lr91wc-vm-test-run-nginx-modsecurity-mainline \
  /nix/store/wh5c6qjz06iw1f57j373yl9nqgkxhw9n-nixpkgs-manual-27.05 \
  /nix/store/bvhckdds159yxvgygyy3w5qkczis113j-libmodsecurity-3.0.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/l3q2fzww3zazrc3bp3hypynwcqjm5kim-libmodsecurity-3.0.17-dev \
  /nix/store/v5792i9hpbl7qfcpmhzjg7algdkpghca-nixpkgs-manual-27.05 \
  /nix/store/zwr4351lx1d7z3y6wnp25mswzm30bdmd-modsecurity-crs-4.32.0 \
  /nix/store/p2blv0jw93c89qmnvv2danfvbymz9rk5-libmodsecurity-3.0.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/z66p1bfy0lczxk4nccp3ya15bfabinx8-nixpkgs-manual-27.05 \
  /nix/store/q29ava575zahivvq9zldsvilv6pyqzkv-libmodsecurity-3.0.17-dev \
  /nix/store/n7zx9k3lsq477wkc2j3521c60ffgixkz-modsecurity-crs-4.32.0 \
  /nix/store/zm79gfrfqfmnccbilxy22sh8h8r8a80z-libmodsecurity-3.0.17
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package still failing to build (also failed on master):

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 1 test built:

- libmodsecurity.tests.nginx-modsecurity
:white_check_mark: 3 packages built:

- libmodsecurity
- nixpkgs-manual
- modsecurity-crs

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package still failing to build (also failed on master):

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- libmodsecurity
- nixpkgs-manual
- modsecurity-crs
:grey_question: 1 package not supported on this runner:

- libmodsecurity.tests.nginx-modsecurity

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- libmodsecurity
- modsecurity-crs
- nixpkgs-manual
:grey_question: 1 package not supported on this runner:

- libmodsecurity.tests.nginx-modsecurity
