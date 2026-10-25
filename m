From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapids-cmake: 26.08.00 -> 26.12.00
Date: Sun, 25 Oct 2026 00:49:39 +0000
Message-ID: <576366.c6391605997@nixpkgs.nixlore.dev>
In-Reply-To: <576366@nixpkgs.nixlore.dev>
References: <576366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576366#issuecomment-6391605997
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025004939.mhTJlKSiGh69Z0gFK5VUV5QID4j-9oZn4_YJ00KhsgM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576366`
Commit: [`9dbb842c127915de7d66cb1b3584564403c6a890`](https://github.com/NixOS/nixpkgs/commit/9dbb842c127915de7d66cb1b3584564403c6a890) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dbb842c127915de7d66cb1b3584564403c6a890..pull/576366/head))
Merge: [`3e8e2a31da5ae39afee78e52d1b3e49c78cd457c`](https://github.com/NixOS/nixpkgs/commit/3e8e2a31da5ae39afee78e52d1b3e49c78cd457c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40147661116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15lxc29cm3y4k6m7krcvx6zvgy4rdand-rapids-cmake-26.10.00 \
  /nix/store/lpb9nnlk0p0fm8gk7brbhprr25rch6g8-cuda13.4-cuco-0-unstable-2026-07-02 \
  /nix/store/1h1qc7d37mxb2gx4c0vfly8md84y5p20-rapids-logger-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ask2zmk8k1jmsfs9ib5aqzksl48437q-rapids-logger-0.2.3 \
  /nix/store/jsfn44pv3jf1im6fmx39ms0clwjdg0r1-cuda13.4-cuco-0-unstable-2026-07-02 \
  /nix/store/llbcm1iv8dajc8sbqqz9n4a5klid0f94-rapids-cmake-26.10.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m3lixljd7lahf0rpq94b8n964anvsf2m-rapids-cmake-26.10.00
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cudaPackages.raft
- cudaPackages.rmm

  :white_check_mark: 3 packages built:

- cudaPackages.cuco
- rapids-cmake
- rapids-logger

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cudaPackages.rmm
- cudaPackages.raft

  :white_check_mark: 3 packages built:

- cudaPackages.cuco
- rapids-cmake
- rapids-logger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rapids-cmake
