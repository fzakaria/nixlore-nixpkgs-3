From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-ef: 10.0.9 -> 11.0.1
Date: Mon, 02 Nov 2026 10:17:21 +0000
Message-ID: <544608.c6574633601@nixpkgs.nixlore.dev>
In-Reply-To: <544608@nixpkgs.nixlore.dev>
References: <544608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544608#issuecomment-6574633601
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102101721.Vafqm6MLXc2u5bwjmR0yVL3_0QocQl0S06u2C8Yx0mU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 544608`
Commit: [`5afb8aebf0f5e2131a897ca3a05af8b0ae87e52d`](https://github.com/NixOS/nixpkgs/commit/5afb8aebf0f5e2131a897ca3a05af8b0ae87e52d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5afb8aebf0f5e2131a897ca3a05af8b0ae87e52d..pull/544608/head))
Merge: [`9b154aa43077e76af6707fad55248b8f2907f74b`](https://github.com/NixOS/nixpkgs/commit/9b154aa43077e76af6707fad55248b8f2907f74b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41426137941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nzld5gpwbrf3dcy837n2ava7gak5y8g-dotnet-ef-10.0.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lnjff6kk1cp2fdfbbp0789mhwwf175cb-dotnet-ef-10.0.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dotnet-ef

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dotnet-ef

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dotnet-ef
