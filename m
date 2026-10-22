From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kics: 2.1.21 -> 2.2.3
Date: Thu, 22 Oct 2026 15:16:31 +0000
Message-ID: <564222.c6344274259@nixpkgs.nixlore.dev>
In-Reply-To: <564222@nixpkgs.nixlore.dev>
References: <564222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564222#issuecomment-6344274259
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022151631.Ri5rWIOdrrb6IADKLKYxlWyOKwabcGG1eal2odAJHAs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564222`
Commit: [`f500115de7b1276e32e230db74d7e448a9c45b33`](https://github.com/NixOS/nixpkgs/commit/f500115de7b1276e32e230db74d7e448a9c45b33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f500115de7b1276e32e230db74d7e448a9c45b33..pull/564222/head))
Merge: [`f78ef35b7a73ce9897967a4577fa4b0aca01853c`](https://github.com/NixOS/nixpkgs/commit/f78ef35b7a73ce9897967a4577fa4b0aca01853c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39802149416/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8x4w49m5mpspg6dsk0jwqclqlg6xpxk-kics-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6x2kvqham3vpvbq0jfiwa75n6axnyy6-kics-2.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnibirmm15dmqr4r5jrdd3n1nwmbci0p-kics-2.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kics

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kics

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kics
