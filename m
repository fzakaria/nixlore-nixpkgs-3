From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwsafe: 1.25.0 -> 1.27.0pre
Date: Tue, 20 Oct 2026 13:36:19 +0000
Message-ID: <573371.c6292146059@nixpkgs.nixlore.dev>
In-Reply-To: <573371@nixpkgs.nixlore.dev>
References: <573371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573371#issuecomment-6292146059
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020133619.vnnzQUqbe5cB82XzQteQ-sGXqlPqtMsTs_sxCQ4N9pI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573371`
Commit: [`f8e40f185557df2e6222a303082cf6a8c527e279`](https://github.com/NixOS/nixpkgs/commit/f8e40f185557df2e6222a303082cf6a8c527e279) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8e40f185557df2e6222a303082cf6a8c527e279..pull/573371/head))
Merge: [`250e63c310e4fdced3fe742f42edc80331c73b58`](https://github.com/NixOS/nixpkgs/commit/250e63c310e4fdced3fe742f42edc80331c73b58)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39430129116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpkzqvyyfdx0633salh9s1rgwh4gvscp-pwsafe-1.26.0fp
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hh2slwhn0ak4awbfnv11iq63xpxxmcwr-pwsafe-1.26.0fp
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnr39k4f4n5n372hkbw8vjfyqvmynwcs-pwsafe-1.26.0fp
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pwsafe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pwsafe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pwsafe
