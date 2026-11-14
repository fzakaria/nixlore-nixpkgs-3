From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange: 0.59.2 -> 0.66.4
Date: Sat, 14 Nov 2026 09:04:13 +0000
Message-ID: <587612.c6874938163@nixpkgs.nixlore.dev>
In-Reply-To: <587612@nixpkgs.nixlore.dev>
References: <587612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587612#issuecomment-6874938163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114090413.9oT_E-9uZTFNrKorMha78sdYBB5dDGXDJgxJM7g3U7U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587612`
Commit: [`8680d31fb265ad6f708018983152e19411733df8`](https://github.com/NixOS/nixpkgs/commit/8680d31fb265ad6f708018983152e19411733df8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8680d31fb265ad6f708018983152e19411733df8..pull/587612/head))
Merge: [`6ddbac37628b77f1ed8f23c3012a07d9792ea69f`](https://github.com/NixOS/nixpkgs/commit/6ddbac37628b77f1ed8f23c3012a07d9792ea69f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578364620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2x8hgx352j1zscz9ppvp4q307hdhxap8-melange-0.64.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4iw7b9cfmksjk3mikc35ikalhvavjxff-melange-0.64.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7h37gpc1zb631rjrax2q8bfisyfqhwva-melange-0.64.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- melange

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- melange

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- melange
