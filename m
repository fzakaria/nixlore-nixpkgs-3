From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotrace: 0.31.11 -> 0.40.1
Date: Fri, 27 Nov 2026 05:41:31 +0000
Message-ID: <593440.c7210856019@nixpkgs.nixlore.dev>
In-Reply-To: <593440@nixpkgs.nixlore.dev>
References: <593440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593440#issuecomment-7210856019
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127054131.7NujBa0jqphLQgTAoJAgZKprwGXV60Di649FVm-9vG0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593440`
Commit: [`697bd62ddb1f2d80f9a96964597785153bb00560`](https://github.com/NixOS/nixpkgs/commit/697bd62ddb1f2d80f9a96964597785153bb00560) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/697bd62ddb1f2d80f9a96964597785153bb00560..pull/593440/head))
Merge: [`ef3daa29e30eb325e8f8419882f1993161c577c6`](https://github.com/NixOS/nixpkgs/commit/ef3daa29e30eb325e8f8419882f1993161c577c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946772613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifsdlkrb7xschqryxdrv8n8pnwmpzbl1-autotrace-0.31.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0x4wdjqry2q4f99rxizp1y5f847a4a2-autotrace-0.31.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apkjwdd8yia6x967vpcvkbszycmqmlfd-autotrace-0.31.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- autotrace

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- autotrace

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- autotrace
