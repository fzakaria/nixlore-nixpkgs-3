From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.52.0 -> 2.55.0
Date: Wed, 21 Oct 2026 03:13:43 +0000
Message-ID: <571155.c6307110381@nixpkgs.nixlore.dev>
In-Reply-To: <571155@nixpkgs.nixlore.dev>
References: <571155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571155#issuecomment-6307110381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021031343.V8pUsW4riwEF5f4nxFS6XelAyp64IBqs0lWVtGW0kKI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571155`
Commit: [`29c2126eb960c129dd5aa496df5c5d04bb2a072c`](https://github.com/NixOS/nixpkgs/commit/29c2126eb960c129dd5aa496df5c5d04bb2a072c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29c2126eb960c129dd5aa496df5c5d04bb2a072c..pull/571155/head))
Merge: [`ce9bde90e108779c088ec20be6138e8bea418fc1`](https://github.com/NixOS/nixpkgs/commit/ce9bde90e108779c088ec20be6138e8bea418fc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39537031728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r5i0xq9hbzyfw9fddbjp9g8bb1cvvjcj-hamrs-pro-2.52.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kpgdiwgyz9if53kjd6iplva17lz6l0bl-hamrs-pro-2.52.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hamrs-pro
