From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: 20.0.48 -> 20.1.4
Date: Sat, 14 Nov 2026 09:10:41 +0000
Message-ID: <587574.c6875009912@nixpkgs.nixlore.dev>
In-Reply-To: <587574@nixpkgs.nixlore.dev>
References: <587574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587574#issuecomment-6875009912
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114091041.PSBXeV4or6fpc8qjyL_POOuAeDbqpC-epu7BVXBWT6U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587574`
Commit: [`269d68cc5e4ea8abaa72f206e969a66570fce24b`](https://github.com/NixOS/nixpkgs/commit/269d68cc5e4ea8abaa72f206e969a66570fce24b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/269d68cc5e4ea8abaa72f206e969a66570fce24b..pull/587574/head))
Merge: [`49416e353b1a63eae320d69e85720236c6633c7c`](https://github.com/NixOS/nixpkgs/commit/49416e353b1a63eae320d69e85720236c6633c7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578843938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kh3y2slirc89p0dmhkcgxn7qk8305kx7-ccusage-20.0.50
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nfrd3rzj13p5src9acmyhv34jg6ziix-ccusage-20.0.50
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8cj69db6kdxhk5byzd8a0l4p3s26c3fn-ccusage-20.0.50
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ccusage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ccusage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ccusage
