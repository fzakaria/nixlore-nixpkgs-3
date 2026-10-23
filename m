From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stripe: 15.5.1 -> 17.2.0
Date: Fri, 23 Oct 2026 04:05:05 +0000
Message-ID: <558060.c6357103213@nixpkgs.nixlore.dev>
In-Reply-To: <558060@nixpkgs.nixlore.dev>
References: <558060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558060#issuecomment-6357103213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023040505.5DAznwt9Kc1ZLCy52yC-WoUUksyZz9nbKXpfa35bN1U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558060`
Commit: [`a0937fd5cae8f004f0a5ce2ab43e2307438d5720`](https://github.com/NixOS/nixpkgs/commit/a0937fd5cae8f004f0a5ce2ab43e2307438d5720) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0937fd5cae8f004f0a5ce2ab43e2307438d5720..pull/558060/head))
Merge: [`5078293175dd5f661a85212342a499237b476fc1`](https://github.com/NixOS/nixpkgs/commit/5078293175dd5f661a85212342a499237b476fc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39897952011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbfij9w23nsj1ak5hxfq612kflgfzsnz-python3.13-stripe-16.0.0-dist \
  /nix/store/4705s7x4fslqpvkdfcrm8mmjfg98zhaa-python3.14-stripe-16.0.0-dist \
  /nix/store/x3zrpfaz98fm1pa7ifp580nyawivgqz6-python3.13-stripe-16.0.0 \
  /nix/store/1wabnnw9zd8qqh5maq3mh474ndy2fc88-gigalixir-1.15.0-dist \
  /nix/store/1nh98b0yiyh30cl6mhd04q0whbppc2q4-python3.14-stripe-16.0.0 \
  /nix/store/sb794q2npdv648pl8prvdkmxgv8avrxl-gigalixir-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25xnaw3ax6rfxh6ad9y2h5z4glj99dhk-python3.14-stripe-16.0.0 \
  /nix/store/y0qv7yckz92aqr597pbkv7srjnxh9dlr-python3.13-stripe-16.0.0 \
  /nix/store/2kvld89zcz35z5mysv87f51gpa9g1j8f-gigalixir-1.15.0 \
  /nix/store/i644illx8qawwjjix20nn1nxj3rd5i5g-gigalixir-1.15.0-dist \
  /nix/store/yp6iljbwc5lny2q01yfbd1q43lb9c65j-python3.13-stripe-16.0.0-dist \
  /nix/store/867ijbadrdy734fnravcna68n0qg27bj-python3.14-stripe-16.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vx4fh2r439kjiqnfi2vq39340mqvhwk-python3.13-stripe-16.0.0 \
  /nix/store/br4c6c12mwymmfmcik5j1p28bignbffq-python3.13-stripe-16.0.0-dist \
  /nix/store/62jn4jzvyihxsy4kpwiw5yj61q3m6r42-python3.14-stripe-16.0.0 \
  /nix/store/dx0svsgld4pmrpnyzjllb7xryv6iq7r5-gigalixir-1.15.0 \
  /nix/store/vw1k1c8dvlgx2pig3pf1n1mcrg4f18cj-python3.14-stripe-16.0.0-dist \
  /nix/store/7k10l1hk4g3286mpmy4lj06i9al09cph-gigalixir-1.15.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stripe
- python313Packages.stripe
- gigalixir

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stripe
- python313Packages.stripe
- gigalixir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gigalixir
- python313Packages.stripe
- python314Packages.stripe
