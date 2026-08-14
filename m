From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Fri, 14 Aug 2026 00:11:41 +0000
Message-ID: <506145.c5287839029@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#issuecomment-5287839029
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260814001141.VT_rQiLr-dSjWDTeIfVZAw74eMOSzFOsbjQUgsCHjLk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 506145`
Commit: [`de992a4cf634ab6854fb3bc28a2074ad529d78fb`](https://github.com/NixOS/nixpkgs/commit/de992a4cf634ab6854fb3bc28a2074ad529d78fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de992a4cf634ab6854fb3bc28a2074ad529d78fb..pull/506145/head))
Merge: [`2d5b45bd50064369d2a047cdfd5a2d081a4e2ae4`](https://github.com/NixOS/nixpkgs/commit/2d5b45bd50064369d2a047cdfd5a2d081a4e2ae4)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31756061522/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dn1q3rwsxk78kx6q6rszipmaqaxrfpmp-python3.13-extra-platforms-13.5.1-dist \
  /nix/store/329av9q5xlkpi0ki3l78q0g0ax32lnvx-python3.13-extra-platforms-13.5.1 \
  /nix/store/76masbq8qfilwi402wncsdgr8f8mkz5j-python3.13-click-extra-8.6.2-dist \
  /nix/store/f3w9qzv6my9m3iak4kfkhfx3ibym7blc-python3.14-click-extra-8.6.2 \
  /nix/store/94nvwdbbgvvy005xshillkfxyamr387a-python3.14-click-extra-8.6.2-dist \
  /nix/store/92siv86bd6na2gpzwa5lrywwyz1yy7vi-meta-package-manager-7.4.1-dist \
  /nix/store/vxhghk03v121lzb3qq2d71bfl2q4yadz-python3.13-click-extra-8.6.2 \
  /nix/store/rkm1xpvl0wx3yn9j118mm498fd72szcx-meta-package-manager-7.4.1 \
  /nix/store/b0dvi0xs5lpy3avbn08c63gabjprr51d-python3.14-extra-platforms-13.5.1-dist \
  /nix/store/v19c6lx1pd8lwsdals554vy40kxx80fd-python3.14-extra-platforms-13.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/538wsd5i42723ms538mxn8ajv7zashwv-python3.14-click-extra-8.6.2 \
  /nix/store/9lav30cmfj7wckwywlncfla0r604332l-python3.13-extra-platforms-13.5.1-dist \
  /nix/store/j6jxlairbjhmjcpr0jzlb2kinsqfpl14-python3.13-click-extra-8.6.2-dist \
  /nix/store/bj4pbdly3b603390qv9rh2rlq3p20nkl-python3.14-extra-platforms-13.5.1-dist \
  /nix/store/7pxzd0nbvlj8hhnkc6mbpbb32nlb0ywp-python3.13-extra-platforms-13.5.1 \
  /nix/store/wwazlrp9b5j1wjl5yzxdrxrh5862y11z-python3.13-click-extra-8.6.2 \
  /nix/store/s7fzd9w980z7kd0nfq7y6acbwx8w0yyk-meta-package-manager-7.4.1 \
  /nix/store/s4m02apgw1k9d7sl02y66l91h9vrjhgn-python3.14-extra-platforms-13.5.1 \
  /nix/store/05kclhjk3lsrkjm9v4znyibxny77fv5b-meta-package-manager-7.4.1-dist \
  /nix/store/0w2lbrahms34khgadlksac2g8fhdcnc4-python3.14-click-extra-8.6.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vq8ag5x4ky2a77mzb30ss51g0ky5v88h-python3.14-extra-platforms-13.5.1-dist \
  /nix/store/5xqg15ry8i4crdrmfgv3aakdww0ch4a7-python3.14-extra-platforms-13.5.1 \
  /nix/store/77j020ipvwg1pg1zj61q05546w3kn5ll-python3.13-extra-platforms-13.5.1-dist \
  /nix/store/dnzr2hjnmpkh6kw3xrwkb9967225gsn0-python3.13-extra-platforms-13.5.1
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- meta-package-manager
- python313Packages.click-extra
- python313Packages.extra-platforms
- python314Packages.click-extra
- python314Packages.extra-platforms

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- meta-package-manager
- python313Packages.click-extra
- python313Packages.extra-platforms
- python314Packages.click-extra
- python314Packages.extra-platforms

---
### `aarch64-darwin` (sandbox = true)
:x: 3 packages failed to build:

- meta-package-manager
- python313Packages.click-extra
- python314Packages.click-extra
:white_check_mark: 2 packages built:

- python313Packages.extra-platforms
- python314Packages.extra-platforms
