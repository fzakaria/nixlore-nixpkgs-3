From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-otp: 1.7.0 -> 1.8.1
Date: Mon, 26 Oct 2026 22:12:50 +0000
Message-ID: <562620.c6428565046@nixpkgs.nixlore.dev>
In-Reply-To: <562620@nixpkgs.nixlore.dev>
References: <562620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562620#issuecomment-6428565046
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026221250.0ZIaEKSzosysOcbqG1SUt0CMy4DrlvZ4LIYUPDYPE8w@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562620`
Commit: [`23284f619622ffd2f10e6495cbfe645680c6ece3`](https://github.com/NixOS/nixpkgs/commit/23284f619622ffd2f10e6495cbfe645680c6ece3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23284f619622ffd2f10e6495cbfe645680c6ece3..pull/562620/head))
Merge: [`255231cf34d8e0bc6e19be0ce6733501cde4c3fc`](https://github.com/NixOS/nixpkgs/commit/255231cf34d8e0bc6e19be0ce6733501cde4c3fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404298748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m55lgdshvpv1d2vgm32z4p3xvp3mpki5-inventree-1.5.6-dist \
  /nix/store/gghjai445vkkil1ak1wps1qdw5i63z49-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/8xk8qv92xz1rfbnkgv9rkppywgbibyss-weblate-2026.9.1 \
  /nix/store/p4xxjwbds2sg1yq4igbf6x1g834zvgsr-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/naqnars8gzywd1j6hg0b7nhfw2lw9p65-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/7lrzprvqsk23zpc77pki96kpkqng6fki-python3.13-django-otp-1.7.5-dist \
  /nix/store/nacqwvhprx5y1lhrp74lrjjswpn9pyd2-pretix-2026.8.0 \
  /nix/store/gkn6wfxxwx532fgaq896dcy7srlds0cv-python3.13-django-otp-1.7.5 \
  /nix/store/w3jv6wlraxvl2gnz4l49cyrmb6qgp97m-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/1y10sayxd9x04rhamzipywgk97zy1x5g-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/n0vivc1p2flj4y4jjiyrdmmhnmzbqp7m-inventree-1.5.6 \
  /nix/store/sy152l6f8ghslh20hv6238f3fh6sbz9i-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/9vb39n1zh1jhbwxvwrzvcxwkf9h3q6pk-weblate-2026.9.1-static \
  /nix/store/08gbc58d1ifrx80sk99mklzn3sr650m9-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/iw8b6bk217j2nmsbnl31nqvcw333yykb-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/p4zm034w1q2f2z0x5nhicsdk0vj669dz-python3.14-django-otp-1.7.5 \
  /nix/store/a8dqxhajndb5cmjwffivh11mmpgalc1l-pretix-2026.8.0-dist \
  /nix/store/ki644plsgsqil150948bz4wn2xjash9i-weblate-2026.9.1-dist \
  /nix/store/wb7npbyl2jsrq3hq032lrpkb7vkjnifa-python3.14-django-otp-1.7.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43fdarvg168nzma312kv9bx31xfmahvc-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/inl2bdf8a21f2432bn7sjlfsg3x57hxm-weblate-2026.9.1-static \
  /nix/store/wd8pk56ji3jp8g5fqs5qqlzljg7h3cas-python3.14-django-otp-1.7.5-dist \
  /nix/store/0jjjh5qgjz5ndcn4y1110wsyib9vkwvg-python3.14-django-otp-1.7.5 \
  /nix/store/qjxz0cnm6msz09ssh5fga5nqjnssjqbj-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/wyvfs5vd1g9vmm522fbgpiq3czq2xa04-inventree-1.5.6 \
  /nix/store/29j4nm1l6zj6lgiffhvrcv7fmx08n0dm-inventree-1.5.6-dist \
  /nix/store/prhzvnybd1w59vyrjsrmhg8k4qvhiqbc-pretix-2026.8.0-dist \
  /nix/store/bz4akynyvfgni73pqf8ia4fkklr801vv-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/n6qg3nqbp2zm4h8caqxdr1fxww1g6402-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/j6qcrm6lav3ighnqczz2iasbnamxsw75-pretix-2026.8.0 \
  /nix/store/4l712q47b85zn2f5rxv0xxmpqpblnfkb-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/0cssfkzzlr7dnb1hl1z3a6b1x0643qhk-python3.13-django-otp-1.7.5 \
  /nix/store/g6g0wpjcnmdj60jqzpyadx143pfvbz8x-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/4x608i4gflqnpnb48kl25wdfyx7mk4wj-weblate-2026.9.1 \
  /nix/store/cyqrjk79hygn8xkl37lzj2vdzxs4sx4x-python3.13-django-otp-1.7.5-dist \
  /nix/store/qkv93ycn0j49hv0a66agxg7zf1p9d3gp-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/6ffar540sv25f3mcj4yihi6v4a2idgh3-weblate-2026.9.1-dist \
  /nix/store/da3b1qplklds6all8cgwijhngcdh3wd4-python3.14-django-two-factor-auth-1.18.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g2vs82n4nxwi30p09ck0q6m6y2awxc06-python3.13-django-two-factor-auth-1.18.1-dist \
  /nix/store/s5vg6z5fvnll75m49lhsgni6ffkgildj-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/d9gg68h1cwd12ri6lv60jnhryk96mk3d-python3.14-django-otp-1.7.5-dist \
  /nix/store/gg1vggnhcv3qmgjkmmsr9lzqy1pxdjdg-python3.13-django-two-factor-auth-1.18.1 \
  /nix/store/s6kinvxlj9kw3as84lv5xsbldh92wmjd-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/fa9kix180v26k5zj91pbn12rijhhgzcx-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/lg1d23nsfbg6897s33qwy8nw85dry37l-python3.14-django-two-factor-auth-1.18.1-dist \
  /nix/store/s0ywqlkd6jqh5hdmm3ai35q8gy550pvp-python3.13-django-otp-1.7.5 \
  /nix/store/bn0pv0r47ysdg8vsnc0zd383mq118ba4-python3.13-django-otp-1.7.5-dist \
  /nix/store/77jh52kqimj56a1yva3ymacv6qni27a2-python3.14-django-two-factor-auth-1.18.1 \
  /nix/store/dlcc55vp865fh71y5fmn8v8d5ksvs7qi-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/7bhvzngh996rxjrm52kc8yn37nyng16g-python3.14-django-otp-1.7.5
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
- weblate
- inventree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.django-otp
- python313Packages.django-otp-webauthn
- python313Packages.django-two-factor-auth
- python314Packages.django-otp
- python314Packages.django-otp-webauthn
- python314Packages.django-two-factor-auth
