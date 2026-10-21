From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: 1.0.0-beta.55 -> 1.1.1
Date: Wed, 21 Oct 2026 03:30:43 +0000
Message-ID: <571082.c6307322178@nixpkgs.nixlore.dev>
In-Reply-To: <571082@nixpkgs.nixlore.dev>
References: <571082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571082#issuecomment-6307322178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021033043.eNBqQ_4QKdqKB44gGoOdaClh3YoSdC9RlJ-Ub6TERDk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571082`
Commit: [`59fae342e83fe1f4057d43888d513f09dda45c06`](https://github.com/NixOS/nixpkgs/commit/59fae342e83fe1f4057d43888d513f09dda45c06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59fae342e83fe1f4057d43888d513f09dda45c06..pull/571082/head))
Merge: [`151e002fd315b1ff16cc1f4915b166c05dd01d4e`](https://github.com/NixOS/nixpkgs/commit/151e002fd315b1ff16cc1f4915b166c05dd01d4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39538076768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/61v1s6wsxjahkjc90l6b2sb92sbsfhnl-kpt-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z12gnkzp6jp0iyxaqj3v2g2bqnm5ilqz-kpt-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgg6j4ljjrnh67dd5wf1phk56kgwl36k-kpt-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kpt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kpt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kpt
