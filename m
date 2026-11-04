From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djlint: 1.44.2 -> 1.54.9
Date: Wed, 04 Nov 2026 08:23:03 +0000
Message-ID: <561768.c6626174694@nixpkgs.nixlore.dev>
In-Reply-To: <561768@nixpkgs.nixlore.dev>
References: <561768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561768#issuecomment-6626174694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104082303.ax1ZfTzIT7CF_0COl_wyINo8HcsAAv33PcSZgV3_eR0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 561768`
Commit: [`1efd3eaaa58b88ce7600f548a57ef33d4a266690`](https://github.com/NixOS/nixpkgs/commit/1efd3eaaa58b88ce7600f548a57ef33d4a266690) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1efd3eaaa58b88ce7600f548a57ef33d4a266690..pull/561768/head))
Merge: [`ff63843e68c399df429cb1506e79fde3ee1c62b4`](https://github.com/NixOS/nixpkgs/commit/ff63843e68c399df429cb1506e79fde3ee1c62b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798505910/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9zgwwa8mkb2yvbr1plnqdw3lqj3xinli-djlint-1.49.9-dist \
  /nix/store/hp06m5nz13c6c68spfa08vf2avx8a81x-djlint-1.49.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3r47bp3kfip1fpr479xggvibrl0giiys-djlint-1.49.9 \
  /nix/store/l2cs2zfqynrmb2f8sh25wc4s9k6g6qr9-djlint-1.49.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0nllmhs2vgj5qdmdik88n1l3krsq8y2-djlint-1.49.9-dist \
  /nix/store/z7yvkk3gxwhv2qdincicwhfs0r5kk4kp-djlint-1.49.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- djlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- djlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djlint
