From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylsl: 1.18.6 -> 1.20.1
Date: Thu, 26 Nov 2026 04:14:07 +0000
Message-ID: <592790.c7182415133@nixpkgs.nixlore.dev>
In-Reply-To: <592790@nixpkgs.nixlore.dev>
References: <592790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592790#issuecomment-7182415133
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126041407.iME7Y5H991zdNd5MlVTfsnUVE5McZ8Fpha9VFFenCR4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592790`
Commit: [`bbefc96efb1749d22dff85677554eb37899cb730`](https://github.com/NixOS/nixpkgs/commit/bbefc96efb1749d22dff85677554eb37899cb730) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbefc96efb1749d22dff85677554eb37899cb730..pull/592790/head))
Merge: [`f9280032e742d9618629c0262c774b601bb60351`](https://github.com/NixOS/nixpkgs/commit/f9280032e742d9618629c0262c774b601bb60351)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45752605700/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8khxs1wzgccj0ni8hgvjr0aqdzm3gfs-python3.14-pylsl-1.19.0 \
  /nix/store/jvcjr2bihmqf34g02vf576bjkbk6xr5f-python3.13-pylsl-1.19.0-dist \
  /nix/store/c01d76vwkc1s0lh714nq6chkbxw2xpjl-python3.14-pylsl-1.19.0-dist \
  /nix/store/b4xn42bm1jh1jrz0lp9bwxx1wzdi7ca4-python3.13-pylsl-1.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i2xdbhjfxm453nyfwd2i3s6bjxn6xg9n-python3.14-pylsl-1.19.0-dist \
  /nix/store/df1r7fsmgb498p8kh2nxyq4j94myfyr8-python3.13-pylsl-1.19.0-dist \
  /nix/store/0k96crq5ss84n1krkk1byhrndp7am79x-python3.14-pylsl-1.19.0 \
  /nix/store/a37w5i0dkazip7yvi3f3b4qrsr2v2z14-python3.13-pylsl-1.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pylsl
- python313Packages.pylsl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pylsl
- python313Packages.pylsl

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pylsl
- python314Packages.pylsl
