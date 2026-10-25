From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livekit-protocol: 1.1.17 -> 2.1.0
Date: Sun, 25 Oct 2026 11:14:46 +0000
Message-ID: <538677.c6396930900@nixpkgs.nixlore.dev>
In-Reply-To: <538677@nixpkgs.nixlore.dev>
References: <538677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538677#issuecomment-6396930900
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025111446.rSXbgw4F19aA3eVqT-ubuFeOYF3iB9iCcX0eShjNrOI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 538677`
Commit: [`869e7890dce241683ed7a3a12c4767398ff3918c`](https://github.com/NixOS/nixpkgs/commit/869e7890dce241683ed7a3a12c4767398ff3918c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/869e7890dce241683ed7a3a12c4767398ff3918c..pull/538677/head))
Merge: [`75247517aeb2645fe7cf0372b3c79667128b7413`](https://github.com/NixOS/nixpkgs/commit/75247517aeb2645fe7cf0372b3c79667128b7413)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40187255036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0drkyyah7lzngcxd48vvwxr7yshplvq-python3.14-livekit-api-1.1.0-dist \
  /nix/store/6gmlnr98fsbgs647wppl6lh88c83qvy9-lasuite-meet-1.36.3-dist \
  /nix/store/qq1f7pn1dvd3wnimhpjgrb88xwfqr134-python3.14-livekit-protocol-1.1.27 \
  /nix/store/ijynic2xqh8ilfa3x60sd3g4lipcb2b8-python3.13-livekit-api-1.1.0-dist \
  /nix/store/c86r125rks23bkz96f1rl1c64jaa3v5m-python3.14-livekit-protocol-1.1.27-dist \
  /nix/store/3li7kprjyyps03d4sh4giawhrpyylvw8-python3.13-livekit-protocol-1.1.27-dist \
  /nix/store/7ygxfvlcaq0br18mglkkhf6ns94hw5sh-python3.14-livekit-api-1.1.0 \
  /nix/store/kifcr53c6azffcrik2ac0waqxfv1ikmg-python3.13-livekit-api-1.1.0 \
  /nix/store/w4cdblbpyk15wfx3i1nyg33az7c5690w-python3.13-livekit-protocol-1.1.27 \
  /nix/store/ynknfzsrldzjfzs147q9k3fxp2a4m1jc-lasuite-meet-1.36.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdmbaj5nxrzprl9a4w2339w0qkb5v6dn-python3.14-livekit-protocol-1.1.27 \
  /nix/store/89vps2bhyi95fd9xaqf11k4m4isxwmdp-python3.14-livekit-api-1.1.0 \
  /nix/store/b902sxr9g5iyicc4fm29cgk70f1hfh7b-python3.13-livekit-protocol-1.1.27-dist \
  /nix/store/l0rs5qcayws7xh8qs7ggwi8r2ks8grwj-python3.13-livekit-api-1.1.0 \
  /nix/store/qh129k55dvwszji0rw34sf7dgzv68jqp-lasuite-meet-1.36.3 \
  /nix/store/6s10zb6z0vzgymh1ys0p5km2nssm634d-lasuite-meet-1.36.3-dist \
  /nix/store/k5wd2qzb4x1iplw5xyab93jlwgwam7bg-python3.13-livekit-api-1.1.0-dist \
  /nix/store/lpjdsmyclcy1cgfhr8cyb0clplmsydwf-python3.13-livekit-protocol-1.1.27 \
  /nix/store/026fyzzgqrpyjssv5l7d5hhgzh6hrpqp-python3.14-livekit-protocol-1.1.27-dist \
  /nix/store/csv6f21mw3l1vxnx475m4l6n29bxc0ba-python3.14-livekit-api-1.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldnrxasmy2aad3xj2jgfmc39a4cz3xx6-python3.14-livekit-api-1.1.0-dist \
  /nix/store/xgdlcvkvh8rf3kflwp1h1z22a15cyhr4-python3.13-livekit-protocol-1.1.27-dist \
  /nix/store/vba68bi9dybchxy5di2682ls6fyyr20d-python3.13-livekit-api-1.1.0-dist \
  /nix/store/48izq1bq7adh9h4nqsjc8fcaq205ckdz-python3.14-livekit-protocol-1.1.27-dist \
  /nix/store/2gy9czj2yj96praih34nj0p7ga2s05i2-python3.14-livekit-protocol-1.1.27 \
  /nix/store/rasxlp02qm6xm892sbcy61xsb55fpjq1-python3.14-livekit-api-1.1.0 \
  /nix/store/lqbwva276h68qhgfpd4p7wmd5rw1qlgf-python3.13-livekit-api-1.1.0 \
  /nix/store/dh90sjbznk57hjd2xa47qfkjwpdha05m-python3.13-livekit-protocol-1.1.27
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.livekit-protocol
- python314Packages.livekit-api
- python314Packages.livekit-protocol
- python313Packages.livekit-api
- lasuite-meet

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.livekit-protocol
- python313Packages.livekit-api
- python314Packages.livekit-protocol
- python314Packages.livekit-api
- lasuite-meet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.livekit-api
- python313Packages.livekit-protocol
- python314Packages.livekit-api
- python314Packages.livekit-protocol
