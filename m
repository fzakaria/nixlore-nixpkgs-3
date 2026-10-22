From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-otp: 1.7.0 -> 1.8.1
Date: Thu, 22 Oct 2026 19:11:09 +0000
Message-ID: <562620.c6349084591@nixpkgs.nixlore.dev>
In-Reply-To: <562620@nixpkgs.nixlore.dev>
References: <562620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562620#issuecomment-6349084591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022191109.ctoouME1zMHAIMsbjHLqHOPxaWVa1DuLppt3cZmi0mY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562620`
Commit: [`684f07ab142202f23a6ede318aed31c179ac271f`](https://github.com/NixOS/nixpkgs/commit/684f07ab142202f23a6ede318aed31c179ac271f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/684f07ab142202f23a6ede318aed31c179ac271f..pull/562620/head))
Merge: [`27c9add3521d6d91261665615ab05919950caf5d`](https://github.com/NixOS/nixpkgs/commit/27c9add3521d6d91261665615ab05919950caf5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39830627327/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/67sg5fj8w79bi8rzn65asq97vrxcbswv-inventree-1.5.6-dist \
  /nix/store/6vcya3shkq4s7s8dbrbzknrhgrp8xs7z-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/cq0rvplissfpkqdm8hjkz8h7ynm9m4l6-weblate-2026.9.1 \
  /nix/store/m1jdj25yxr7s7jj961k5h27m083wd2vy-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/fd8jlzb7rpcyjzvf05k3hs6cmv7dry84-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/phyrwilg50l991skxy62y11ik88dbp32-python3.13-django-otp-1.7.4-dist \
  /nix/store/lh9yxkp330gz5jgys7wdlx9m4bm66j4c-pretix-2026.8.0 \
  /nix/store/1jny8vbbifs4z9g5sm5mc76nc75fdr3g-python3.13-django-otp-1.7.4 \
  /nix/store/mdph7yh01j6fabicj5an2ff87lf3cnlj-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/ibxh1z9x8fhrh7anmzbbzx3rgpvir2gy-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/fbqnqyk3n9qd0g174vqanwygw0c4fwbq-inventree-1.5.6 \
  /nix/store/4vcas91m98h59wbdi043rnsr8vfaqmyd-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/5x4j8lmmrv6v3y6k04ygkiyx6j3v4qj1-weblate-2026.9.1-static \
  /nix/store/x5zdc19w697d1afn9ld2rnwysvqmjxkm-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/kpxdi77sdngl2saqrqxsc5f08pl9nffv-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/jygvc530jbv1ad0hq9a8w47srlb9nmmg-python3.14-django-otp-1.7.4 \
  /nix/store/2ijvnqglv20w6gkbghy7lkq6gkgww1xz-pretix-2026.8.0-dist \
  /nix/store/39npcx0p80qm0hajchgqbvza85l546my-weblate-2026.9.1-dist \
  /nix/store/4j1q88r0flrbsxaz9007lnfx2rkq073z-python3.14-django-otp-1.7.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7z7zi9zs603w8d9pycjjzfdrxkdyfqkw-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/ld4ydkxaddk91yqnsrjxzr44b28k7xr5-weblate-2026.9.1-static \
  /nix/store/00w8hxg2f4vz7sqjkl9hgjhkmm34m8l1-python3.14-django-otp-1.7.4-dist \
  /nix/store/ni0ypyqsqfa020cwq8qx2vhbii4fr961-python3.14-django-otp-1.7.4 \
  /nix/store/zac7wvb9326xxx7b0ahfja8scwk9pjcc-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/8186s13mmqpnbg3fnw6a1j36y9hwf53m-inventree-1.5.6 \
  /nix/store/9vq9xr5n2jpy5hsddrw5bk1jr4ykcsjg-inventree-1.5.6-dist \
  /nix/store/msvvlx3am3vpd7i6hkc7wch25w6zmnq2-pretix-2026.8.0-dist \
  /nix/store/ndqasyx471zbhr0r2c7ynjlv7a9irsj6-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/fhyb8w4big6h1fi0sby3ir2c9myfqlgf-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/j56ddwl5339lshg7cqsf8l8kvvlglv93-pretix-2026.8.0 \
  /nix/store/z8p086j9a2lcgajhac69b0pwmp2w4cr8-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/y3yamz7j0crz7xv3y1x6giz3330c01ik-python3.13-django-otp-1.7.4 \
  /nix/store/hyy3aahr4z8dxfdj1jddlhdl4ix32qh9-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/dyqhyydf4ny25jc7aib2x067isvwgwsm-weblate-2026.9.1 \
  /nix/store/xjac5xgpw0j00fycqynspr4avgwj21y5-python3.13-django-otp-1.7.4-dist \
  /nix/store/y4mafp3hr95r3ay4iwg1kxi1aysnhkn8-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/xz9yk8qi06c9xfr87gx69inr6yy1y9my-weblate-2026.9.1-dist \
  /nix/store/h30z82arc59466fgyivkxz629mwh61by-python3.14-django-two-factor-auth-1.18.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1gx2fbb98v0cjn764ff0n3fkpw2226d-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/xni7rqrwspird3f4s7kvwhsljks8w2k1-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/20sag39lk5ys7yvmmmhrs9byxvmwpjr4-python3.14-django-otp-1.7.4-dist \
  /nix/store/dkvac4m79zcciqlkniamxkgwasyi4d9z-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/ayfw0siqm6g9zangjx9p76bpr54y9qp3-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/w6q5dpn7jx36ybz6j1s4338f8h8r0hvp-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/pd4qp3bbrynmha27bvnmadb9rknnnfvs-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/hcfhywbjmww5gvg8zxiq4aahy8dzdvif-python3.13-django-otp-1.7.4 \
  /nix/store/vkgzayy95d7665cf4yp68dw5vd3j8j2z-python3.13-django-otp-1.7.4-dist \
  /nix/store/zgq7rfjlb3sf704ldapj3i4rqbljj01z-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/9b712v354w931zz3lv54qidka1wgxx0m-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/s2var224b7k451g0rzf2a0ibjmk1s82n-python3.14-django-otp-1.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-two-factor-auth
- python314Packages.django-otp
- python314Packages.django-otp-webauthn
- python314Packages.django-two-factor-auth
- pretix
- inventree
- weblate

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-two-factor-auth
- python314Packages.django-otp
- python314Packages.django-otp-webauthn
- python314Packages.django-two-factor-auth
- pretix
- inventree
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-two-factor-auth
- python314Packages.django-otp
- python314Packages.django-otp-webauthn
- python314Packages.django-two-factor-auth
