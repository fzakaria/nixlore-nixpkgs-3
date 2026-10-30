From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: 4.1.6 -> 4.1.8
Date: Fri, 30 Oct 2026 18:55:05 +0000
Message-ID: <563679.c6531043931@nixpkgs.nixlore.dev>
In-Reply-To: <563679@nixpkgs.nixlore.dev>
References: <563679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563679#issuecomment-6531043931
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030185505.q4ZUHgnj4OS-2kdKQcyv1dwh0G5DubW21kxDpwp7ATo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563679`
Commit: [`9c1be67b4a864ac895f861e552e9196474c89c10`](https://github.com/NixOS/nixpkgs/commit/9c1be67b4a864ac895f861e552e9196474c89c10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c1be67b4a864ac895f861e552e9196474c89c10..pull/563679/head))
Merge: [`9eb397e3ddd2c8c95fe0511614c849a8c59c12a2`](https://github.com/NixOS/nixpkgs/commit/9eb397e3ddd2c8c95fe0511614c849a8c59c12a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41109636663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz9ld94nzgpyiliprmrzmr74q6s57j74-argo-workflows-4.1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4187f2z16sl1v1n0sdc7ww62i1fll0i6-argo-workflows-4.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- argo-workflows

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- argo-workflows

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- argo-workflows
