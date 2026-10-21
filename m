From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcey: 3.6.5 -> 3.9.6
Date: Wed, 21 Oct 2026 22:18:55 +0000
Message-ID: <567919.c6327793919@nixpkgs.nixlore.dev>
In-Reply-To: <567919@nixpkgs.nixlore.dev>
References: <567919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567919#issuecomment-6327793919
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021221855.8SmFshGuA7xZ0IRWW6-Ghfq9KJOxbufT6yMS3bF2UY4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567919`
Commit: [`0ff7ed467de82c3d6ee10bd81faeaa0eb990ca7f`](https://github.com/NixOS/nixpkgs/commit/0ff7ed467de82c3d6ee10bd81faeaa0eb990ca7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ff7ed467de82c3d6ee10bd81faeaa0eb990ca7f..pull/567919/head))
Merge: [`dd7a0810ff35023ff122a39773c2100dccd5bc15`](https://github.com/NixOS/nixpkgs/commit/dd7a0810ff35023ff122a39773c2100dccd5bc15)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39684745859/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/insp3b2ga0pwg971wz0gmg5fc0l48cf3-sourcey-3.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vjr64c1sdgdrqasav9clq2cz9frqckym-sourcey-3.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4nk9hlk85fhvchgilh97313mynfvqvs-sourcey-3.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sourcey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sourcey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sourcey
