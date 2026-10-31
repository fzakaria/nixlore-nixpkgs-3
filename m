From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shap: 0.52.0 -> 0.55.0
Date: Sat, 31 Oct 2026 16:20:50 +0000
Message-ID: <452662.c6545992727@nixpkgs.nixlore.dev>
In-Reply-To: <452662@nixpkgs.nixlore.dev>
References: <452662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452662#issuecomment-6545992727
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031162050.6sKLB3VA2YzleOI1uqp3LN6g8RtcF8CpESJqgAtmH78@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 452662`
Commit: [`7669432f31d99d749d1b03b1f5b4975d4e15afbb`](https://github.com/NixOS/nixpkgs/commit/7669432f31d99d749d1b03b1f5b4975d4e15afbb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7669432f31d99d749d1b03b1f5b4975d4e15afbb..pull/452662/head))
Merge: [`67156582ed464c337a66bec4f19c59261d2b20a5`](https://github.com/NixOS/nixpkgs/commit/67156582ed464c337a66bec4f19c59261d2b20a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41213207510/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hlk0730scf8k9ajd4jb63wzgcnk6flp-python3.14-shap-0.54.1-dist \
  /nix/store/nbb2kz5bs5f6s20f7fbg9jsvs2mx2vij-python3.14-shap-0.54.1 \
  /nix/store/jr79f9lykx05l3025zjbjl755bba84b7-python3.13-shap-0.54.1 \
  /nix/store/bkx664bh64pfdbxahnvhkvg3cpm1vvq5-python3.13-shap-0.54.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9cvbzizp54b0c3j6mym8vgd7nnvi7q7l-python3.13-shap-0.54.1-dist \
  /nix/store/njms2vdd854fgmbv2dvgm49p8vp5irnb-python3.13-shap-0.54.1 \
  /nix/store/3l6cw2xh7b513q0sngalggifi2pk37fj-python3.14-shap-0.54.1-dist \
  /nix/store/218syihi8fxi0mz1ndwrb1w7n15n1cx3-python3.14-shap-0.54.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nxcxxi17d6b00fpqzi6rbh1h154cmk1-python3.14-shap-0.54.1 \
  /nix/store/mbilvpbn8v1immgh7nblym0v8d1p4lpb-python3.14-shap-0.54.1-dist \
  /nix/store/k3n4f0pxzajl4hhbmziywns4vmq17dg6-python3.13-shap-0.54.1 \
  /nix/store/nn5szh688rwg0cyaimzqsp7030rsgnfl-python3.13-shap-0.54.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.shap
- python314Packages.shap

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.shap
- python313Packages.shap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.shap
- python314Packages.shap
