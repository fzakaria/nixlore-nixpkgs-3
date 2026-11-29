From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: 0-unstable-2026-03-26 -> 0-unstable-2026-12-30
Date: Sun, 29 Nov 2026 06:57:01 +0000
Message-ID: <594805.c7252167136@nixpkgs.nixlore.dev>
In-Reply-To: <594805@nixpkgs.nixlore.dev>
References: <594805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594805#issuecomment-7252167136
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129065701.7ZqErdfL5fhkw4OkRVcsuf2Xs64VXMqp_10VoyNG9Xs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594805`
Commit: [`79696ff04575e6bb6b89dab5a3f374829c502ae5`](https://github.com/NixOS/nixpkgs/commit/79696ff04575e6bb6b89dab5a3f374829c502ae5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79696ff04575e6bb6b89dab5a3f374829c502ae5..pull/594805/head))
Merge: [`2e936133b7a2cb15448167daf4374f8396757c85`](https://github.com/NixOS/nixpkgs/commit/2e936133b7a2cb15448167daf4374f8396757c85)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46234863607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2i4x92c3306w1jpzzk0pgnc3p3c5gf6z-asmjit-0-unstable-2026-11-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s48kxh8c951wksipm0z1pk57z6a19h3s-asmjit-0-unstable-2026-11-25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlwznnksvrygxfrr73sj66mj71k3kmnm-asmjit-0-unstable-2026-11-25
```
---
### `x86_64-linux`

  :x: 19 packages failed to build:

- blend2d
- pdf4qt
- python313Packages.docling
- docling
- docling-serve
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.docling
- python314Packages.llama-index-readers-docling
- qmapshack
- python313Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit

---
### `aarch64-linux`

  :x: 19 packages failed to build:

- blend2d
- pdf4qt
- docling
- python313Packages.docling
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling-slim
- python313Packages.docling-serve
- python313Packages.docling-jobkit
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling
- python314Packages.docling-slim
- python314Packages.docling-serve
- python313Packages.llama-index-readers-docling
- qmapshack
- python314Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- blend2d
- docling
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-slim
- python314Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit
