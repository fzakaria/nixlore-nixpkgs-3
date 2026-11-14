From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hebcal: 5.17.0 -> 5.19.0
Date: Sat, 14 Nov 2026 07:35:15 +0000
Message-ID: <587950.c6873904748@nixpkgs.nixlore.dev>
In-Reply-To: <587950@nixpkgs.nixlore.dev>
References: <587950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587950#issuecomment-6873904748
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114073515.RYc1yTNodSi2P1hJ611vwO1JNbvXhA9g-Tv6U_QBIZA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587950`
Commit: [`bf80c1ca5e53ebd76b37d4f460a25b6a88b4877f`](https://github.com/NixOS/nixpkgs/commit/bf80c1ca5e53ebd76b37d4f460a25b6a88b4877f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf80c1ca5e53ebd76b37d4f460a25b6a88b4877f..pull/587950/head))
Merge: [`4dfc63fb8ca7c34c74757ccbe05be464cefad6f4`](https://github.com/NixOS/nixpkgs/commit/4dfc63fb8ca7c34c74757ccbe05be464cefad6f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571027405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sn1qzxwvvnxdvg7a0my6lapnl3q3ahrn-hebcal-5.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhnjp2ajl1ki6n900ixxqmlnzghcyxpi-hebcal-5.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jid477fcnr9xldj2if7gicn0xrn126lq-hebcal-5.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hebcal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hebcal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hebcal
