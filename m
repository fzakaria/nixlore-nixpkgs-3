From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvm: 4.3.1 -> 4.4.0
Date: Mon, 19 Oct 2026 23:22:41 +0000
Message-ID: <575436.c6279541528@nixpkgs.nixlore.dev>
In-Reply-To: <575436@nixpkgs.nixlore.dev>
References: <575436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575436#issuecomment-6279541528
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019232241.ODGzxYYIxoYexymeDBzN5Q3k7nCCdMXXD88Vd08WAAM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575436`
Commit: [`9aa23577f9b9078cc72ce0e32e9cd5716f2f4d64`](https://github.com/NixOS/nixpkgs/commit/9aa23577f9b9078cc72ce0e32e9cd5716f2f4d64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9aa23577f9b9078cc72ce0e32e9cd5716f2f4d64..pull/575436/head))
Merge: [`fa07894fd8ca37f95e00866aa56baf41e8bc2f48`](https://github.com/NixOS/nixpkgs/commit/fa07894fd8ca37f95e00866aa56baf41e8bc2f48)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39338918099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/liiryl750jflcwgy16r9bk91lq6kr9ia-fvm-4.3.2 \
  /nix/store/2l18icarg418kcj066vaik89gbl01h11-fvm-4.3.2-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51755a94fd68jcr82sr46xrfgwxqw9d3-fvm-4.3.2-pubcache \
  /nix/store/cnkcrny88c7n61cxvhqdq58l09imzfzv-fvm-4.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pn9iyfm0kkn58bh0dwvhz4dh0s1v1gic-fvm-4.3.2 \
  /nix/store/nkla8an2n1in104gahk9k4avdps57061-fvm-4.3.2-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fvm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fvm
