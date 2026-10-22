From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webauthn: 3.0.0 -> 3.1.0
Date: Thu, 22 Oct 2026 10:35:02 +0000
Message-ID: <568176.c6338665897@nixpkgs.nixlore.dev>
In-Reply-To: <568176@nixpkgs.nixlore.dev>
References: <568176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568176#issuecomment-6338665897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022103502.mnox0p2b_HgYhByU5ekwdCqqHASRg4HZJteyFzkXl_o@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568176`
Commit: [`18f72378a75e5c3fabb83ce97be3884b410745ae`](https://github.com/NixOS/nixpkgs/commit/18f72378a75e5c3fabb83ce97be3884b410745ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18f72378a75e5c3fabb83ce97be3884b410745ae..pull/568176/head))
Merge: [`9af44376502dff00440878b114f8fab6ce35c066`](https://github.com/NixOS/nixpkgs/commit/9af44376502dff00440878b114f8fab6ce35c066)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39673578412/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71hjiq20zwlam2xr9hcspcwj6dsr5bb8-pgadmin-9.18 \
  /nix/store/xjx4g77mag2qgi9r5pv4v650sm3p6pm1-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/igcsqq1alpp8xc40m21c6fqjhimbk3vq-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/2y7b3z66hnh772zf7g7f1kx4gp2qycxl-python3.14-flask-security-5.8.2-dist \
  /nix/store/3jd02s4n4ixhbg0zzbyvjzkx9z1naadp-pgadmin-9.18-dist \
  /nix/store/dkgl2ar441j4c5x6j7js9df63jksrhnc-canaille-0.3.6-dist \
  /nix/store/p46qhnfyiixhj8qhqjmiqd4hsa13qkz4-canaille-0.3.6 \
  /nix/store/dsrdw9s3jqw4mqfq7znc6643j71z2sz9-pgadmin-9.18-dist \
  /nix/store/d4nr8j9gag3gflm5yb5gil9biksyq41k-python3.13-flask-security-5.8.2 \
  /nix/store/wpbds8gy9g0f2a8rlhgbm6p4dbxwmrf2-python3.14-flask-security-5.8.2 \
  /nix/store/s67jqr8yladgbn4ybczi1rg8cmg0p0a7-python3.13-webauthn-3.0.1-dist \
  /nix/store/mw2v9ydfqdqksvj4ksw5gmw95idf2g5p-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/pz8mhr406qg5nc9zs0dijpr71f12c2k3-python3.14-webauthn-3.0.1 \
  /nix/store/23ddmfqhfxzfx2ifg34jlllgdczj3kxj-pgadmin-9.18 \
  /nix/store/c7pfg2y1fgrq64m338mxxi6a1fdskqlk-pretix-2026.8.0-dist \
  /nix/store/ib7arpahg9lwn087zj00jl72zjx8h1rn-python3.13-flask-security-5.8.2-dist \
  /nix/store/p2xb3fir0gbw3z129480d8z5i2r0ym32-weblate-2026.9.1 \
  /nix/store/gg86fd83yzq7ir1zawnayfddvppdgi1f-weblate-2026.9.1-static \
  /nix/store/j45jpi0q4d5ncd6265crnjkagjn72v1a-weblate-2026.9.1-dist \
  /nix/store/wyk8m146mnh5a5xd6gq8q2sxfin6aq5w-pretix-2026.8.0 \
  /nix/store/8yx0z5ibm9bvrr902456w6inyx3gwmpv-authentik-2026.5.6 \
  /nix/store/amqwh41pl1g0nvb678lcw32jpczg4i82-python3.14-webauthn-3.0.1-dist \
  /nix/store/i6g6bp2asaiapgf68zddh81k4zwg4li2-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/jqakwnr854pc18dxzlyay5c92l342fd0-python3.13-webauthn-3.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0i27c0aqmrcgv9fqbpwi94myxxxq923f-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/amqaxq0xdmwz9rvxhz67mqn8m7s9dh3q-python3.14-flask-security-5.8.2 \
  /nix/store/grwk6nyfbdhnqdicv15v3cz3jhb4a4yj-python3.13-flask-security-5.8.2-dist \
  /nix/store/1kz10p8dr9clx822m77z618c42xw28jn-weblate-2026.9.1-static \
  /nix/store/7z9gn26iinlk5vffw5b99mycck0gv04x-python3.14-webauthn-3.0.1-dist \
  /nix/store/m2yknja5f2vgixml7dk9vdm8v47bj54q-python3.13-webauthn-3.0.1-dist \
  /nix/store/j836ygqynzx70lhpfxvgwn15hv8yy83g-pgadmin-9.18 \
  /nix/store/iixwxjg60iqijqnnm1r6x2432pfvjpqg-python3.14-webauthn-3.0.1 \
  /nix/store/nn5531cdj9wqmnlz8d4k2v4dvljrnriv-canaille-0.3.6-dist \
  /nix/store/70gb0bs7qpzv7rqys7pxf29k5miazmzs-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/s4xfz8hps7pfckwzmvq7s1wr9fxnnc5k-pretix-2026.8.0-dist \
  /nix/store/id4mjlxbmvgabdhly3d5n1w3lswq3yw5-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/9nkmyw215b1bdqb1mjj56mhj7azwagjq-pretix-2026.8.0 \
  /nix/store/6fdiwxsqkzvyzvvs37dyfk6ppmji2f95-python3.13-webauthn-3.0.1 \
  /nix/store/fx7bw86fhzh7s9sya4fm2w2vcwiljmf8-canaille-0.3.6 \
  /nix/store/cqrfvpysvy023izf3x1mvafi8ksg4gn2-python3.14-flask-security-5.8.2-dist \
  /nix/store/rza26w8q859883pygbq8c0frpkmg8yhk-pgadmin-9.18-dist \
  /nix/store/2nk4zvpcc4fw3c31m1mvcwfimc2akqxa-python3.13-flask-security-5.8.2 \
  /nix/store/i3dirjc3f5pnshnzklif11r5qlr6qr35-weblate-2026.9.1 \
  /nix/store/6rvz7snyljxny6ini21l3qz7l1ayvcfa-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/zp4aqvm3cd1b1gjmlyzcr3f5cy3fw7fm-authentik-2026.5.6 \
  /nix/store/4ihvv8skngnpgzy3jzirlzkmar7ikm8h-pgadmin-9.18 \
  /nix/store/zfkm5fzswig0dqqchc8w5x0da5ad4l8z-weblate-2026.9.1-dist \
  /nix/store/zh2pbvdsrmqgvkzq3yrir5d060l37ryj-pgadmin-9.18-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05igwnsy8vdkq6ldqzq7gkj1bh46bc8r-python3.13-django-otp-webauthn-0.10.3-dist \
  /nix/store/kgwwcnhadmarfz6gq8gn2q3k2nr8sk4x-python3.13-flask-security-5.8.2 \
  /nix/store/p5sf00wp119vmqzkj3n4j2z7jd1cadm4-python3.14-webauthn-3.0.1 \
  /nix/store/v1v3ngdac2y82dxvqd4g2gnbfgj74j9q-python3.14-flask-security-5.8.2 \
  /nix/store/vcv0s0zr2231p5y73yaij80ic4mqfv86-python3.14-django-otp-webauthn-0.10.3-dist \
  /nix/store/ph6b6n78rd810hmxyg6dag4kj57xq45l-python3.14-django-otp-webauthn-0.10.3 \
  /nix/store/8dir8dahawaj0hzfd4qk5md686kj538n-python3.14-flask-security-5.8.2-dist \
  /nix/store/70x9cvvgjbi0045pybfhdxb1y9r19b1m-python3.13-webauthn-3.0.1 \
  /nix/store/9wn0zz0bcxvbi088a8hj34zj84rwplrm-python3.13-flask-security-5.8.2-dist \
  /nix/store/45x8pniw5rnd0ircnhaaa1hqy5hypr42-python3.13-django-otp-webauthn-0.10.3 \
  /nix/store/d4rzmj2q4i8pg8w8qs3ywymgni8yqlr6-python3.14-webauthn-3.0.1-dist \
  /nix/store/k2sacjf5ad5mkdr1p4zr1hlpbz4q10z5-python3.13-webauthn-3.0.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- irrd

  :white_check_mark: 12 packages built:

- canaille
- pgadmin4
- pgadmin4-desktopmode
- authentik
- python313Packages.flask-security
- python313Packages.webauthn
- python313Packages.django-otp-webauthn
- python314Packages.django-otp-webauthn
- python314Packages.webauthn
- python314Packages.flask-security
- pretix
- weblate

---
### `aarch64-linux`

  :x: 1 package failed to build:

- irrd

  :white_check_mark: 12 packages built:

- canaille
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.django-otp-webauthn
- python313Packages.flask-security
- python313Packages.webauthn
- python314Packages.django-otp-webauthn
- python314Packages.flask-security
- python314Packages.webauthn
- authentik
- pretix
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- pgadmin4
- pgadmin4-desktopmode

  :white_check_mark: 6 packages built:

- python313Packages.django-otp-webauthn
- python313Packages.flask-security
- python313Packages.webauthn
- python314Packages.django-otp-webauthn
- python314Packages.flask-security
- python314Packages.webauthn
