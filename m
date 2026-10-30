From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcxtools: 7.1.2 -> 8.1.1
Date: Fri, 30 Oct 2026 06:25:01 +0000
Message-ID: <579049.c6516457035@nixpkgs.nixlore.dev>
In-Reply-To: <579049@nixpkgs.nixlore.dev>
References: <579049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579049#issuecomment-6516457035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030062501.gHrCOdsxYGro609RQ4Ke9jnKvbFiyIpvm1SonsE2JkI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579049`
Commit: [`6868abe639c00f47730cdf5e5316b7de197ab377`](https://github.com/NixOS/nixpkgs/commit/6868abe639c00f47730cdf5e5316b7de197ab377) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6868abe639c00f47730cdf5e5316b7de197ab377..pull/579049/head))
Merge: [`8940df4cf81fad49704001416ce2ea50655b6180`](https://github.com/NixOS/nixpkgs/commit/8940df4cf81fad49704001416ce2ea50655b6180)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013717099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5izxh335khp7z25qwns253a3vg4810f-hcxtools-8.0.0 \
  /nix/store/bf559r12fj0sq5gh0iyhjxadb1f382lc-wifite2-2.7.0-dist \
  /nix/store/41pjrsa9b0z4k74al070766krvlj7ywx-wifite2-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7p532b3w0bfjdx75xc32ybl1x7p4gip-hcxtools-8.0.0 \
  /nix/store/b3bqfpc2m6hzk9zf32d0sjwmbyg790k1-wifite2-2.7.0 \
  /nix/store/p7a9sfhypmmx0fisahc6q6xykrirnmr5-wifite2-2.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hcxtools
- wifite2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hcxtools
- wifite2
