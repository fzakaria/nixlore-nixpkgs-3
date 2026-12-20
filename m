From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse-graphblas: Remove gcc-wrapper when not compiling with Jit
Date: Sun, 20 Dec 2026 20:29:31 +0000
Message-ID: <603331.c7893992725@nixpkgs.nixlore.dev>
In-Reply-To: <603331@nixpkgs.nixlore.dev>
References: <603331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603331#issuecomment-7893992725
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 603331`
Commit: [`68e07b5986d8d3b7fdaa21ae78eba4e2e2dbdca0`](https://github.com/NixOS/nixpkgs/commit/68e07b5986d8d3b7fdaa21ae78eba4e2e2dbdca0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68e07b5986d8d3b7fdaa21ae78eba4e2e2dbdca0..pull/603331/head))
Merge: [`faa396bb68cde6187b5022cb26b6475b3f6aa341`](https://github.com/NixOS/nixpkgs/commit/faa396bb68cde6187b5022cb26b6475b3f6aa341)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/50674032342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/a9d5gscflabr10vhsc61lzg06a66ifga-suitesparse-lagraph-1.2.2-dev \
  /nix/store/r81ajip2h8kvaf81wxb6wv73padmsqpw-suitesparse-lagraph-1.2.2 \
  /nix/store/rm2pacabclzglyspjxgif145wilvc5m7-suitesparse-graphblas-10.5.3-dev \
  /nix/store/wf2g3gzbd7phc304h11f36pn3fv56wy3-suitesparse-graphblas-10.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/kcq78cxxizjgvj2zhxjdawxf91qpc0zh-suitesparse-graphblas-10.5.3-dev \
  /nix/store/yzwi5hg6d2kilkh7nlsrrhjj41qngqqr-suitesparse-lagraph-1.2.2-dev \
  /nix/store/wc7mr7zw9db52pp9l6c8km22bifcsvfq-suitesparse-lagraph-1.2.2 \
  /nix/store/iggdbyf65rc43nfwb12c752rhmz08axf-suitesparse-graphblas-10.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ghvrxdb6w73xd1fn3fsana22v16qgzsh-suitesparse-graphblas-10.5.3 \
  /nix/store/fcabd78n7wmwyysiwcwz1p2rdhkdqk6d-suitesparse-graphblas-10.5.3-dev \
  /nix/store/042l4h9y6kiky9npgz9jiy5a0afngxvc-suitesparse-lagraph-1.2.2 \
  /nix/store/fnbiv1livpxzgskgvgwsbh049hncg545-suitesparse-lagraph-1.2.2-dev
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- suitesparse-graphblas
- suitesparse-lagraph

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- suitesparse-graphblas
- suitesparse-lagraph

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- suitesparse-graphblas
- suitesparse-lagraph
