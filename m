From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kener: 4.1.10 -> 4.3.3
Date: Thu, 12 Nov 2026 19:32:22 +0000
Message-ID: <586724.c6833840384@nixpkgs.nixlore.dev>
In-Reply-To: <586724@nixpkgs.nixlore.dev>
References: <586724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586724#issuecomment-6833840384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112193222.R3Xh_o9h3tVsxGAob5N8Vh1Uw6ihCuSYXqBnK3eJK6U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586724`
Commit: [`bf7f010c861ed507a00d9d19b8ffa4c010a766dd`](https://github.com/NixOS/nixpkgs/commit/bf7f010c861ed507a00d9d19b8ffa4c010a766dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf7f010c861ed507a00d9d19b8ffa4c010a766dd..pull/586724/head))
Merge: [`47c5d05c32936564aa279b65d9b3f0b5cfa4edcb`](https://github.com/NixOS/nixpkgs/commit/47c5d05c32936564aa279b65d9b3f0b5cfa4edcb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43290262181/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7yxkfax5d2ag4cfg1z898qiyc4aqwbjn-kener-4.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8zs1anwwhhdn6i5ppalb7ajj7mpvgz1g-kener-4.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j1a0kv0r8kp1yzaaypm06i03y4d1q9j-kener-4.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kener

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kener

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kener
