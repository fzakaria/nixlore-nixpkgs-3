From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: 2.12.0 -> 2.13.1
Date: Fri, 30 Oct 2026 07:11:12 +0000
Message-ID: <580184.c6517117501@nixpkgs.nixlore.dev>
In-Reply-To: <580184@nixpkgs.nixlore.dev>
References: <580184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580184#issuecomment-6517117501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030071112.2Hgsp2keoMxzOl5n7hk5yxrUsj0yblx-pi7kVfEgH3I@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580184`
Commit: [`2fe9c2476126df264aa56bbe77e93c431b090b65`](https://github.com/NixOS/nixpkgs/commit/2fe9c2476126df264aa56bbe77e93c431b090b65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fe9c2476126df264aa56bbe77e93c431b090b65..pull/580184/head))
Merge: [`e7f44a6d2cb44035dfa97727e2c27d89a42fcb54`](https://github.com/NixOS/nixpkgs/commit/e7f44a6d2cb44035dfa97727e2c27d89a42fcb54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41017459136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gn3hilgj6x78raq5vx4k47hl755zgq95-cmus-2.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1cvfykksg059yzch6qhm0jcyvv8mrks-cmus-2.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz3sfhk4z6k9hrcqrfvsia8prfv0x5w1-cmus-2.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cmus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cmus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cmus
