From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg: 2.7.5 -> 2.10.0
Date: Fri, 23 Oct 2026 18:06:57 +0000
Message-ID: <543851.c6371529973@nixpkgs.nixlore.dev>
In-Reply-To: <543851@nixpkgs.nixlore.dev>
References: <543851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543851#issuecomment-6371529973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023180657.2uNzYwTatb4jBNwXidcV2hemW7oTLYano02QcuZodcc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 543851`
Commit: [`908d4ce3d51d0268fcf6a8dcef5e1346764ffff7`](https://github.com/NixOS/nixpkgs/commit/908d4ce3d51d0268fcf6a8dcef5e1346764ffff7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/908d4ce3d51d0268fcf6a8dcef5e1346764ffff7..pull/543851/head))
Merge: [`40487629fb4558a475005d070ced69f05fe9a73a`](https://github.com/NixOS/nixpkgs/commit/40487629fb4558a475005d070ced69f05fe9a73a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40000041736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1zv5iwgvz4q3sc27j3k30l4f9yngfgs-pkg-2.8.2 \
  /nix/store/6rv9y2bppbnkxqwyh5jl1b538mgh3h3g-pkg-2.8.2-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7im1iwrasq8b7d9xv2hvapwrk52h9cja-pkg-2.8.2 \
  /nix/store/8sd9634fcqkpbfxjz55p9bl9n1pjd5wx-pkg-2.8.2-debug
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkg

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
