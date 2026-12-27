From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix build with cargo 1.100
Date: Sun, 27 Dec 2026 16:55:17 +0000
Message-ID: <608070.c8125557137@nixpkgs.nixlore.dev>
In-Reply-To: <608070@nixpkgs.nixlore.dev>
References: <608070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608070#issuecomment-8125557137
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 608070`
Commit: [`744b0b31bd4afadd8373940b5a469712d3648516`](https://github.com/NixOS/nixpkgs/commit/744b0b31bd4afadd8373940b5a469712d3648516) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/744b0b31bd4afadd8373940b5a469712d3648516..pull/608070/head))
Merge: [`79ecf84fe18b3a80fc6a664cb03629d967e2ac0e`](https://github.com/NixOS/nixpkgs/commit/79ecf84fe18b3a80fc6a664cb03629d967e2ac0e)

Triggered by @nekowinston (79978224)
Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/52137236621/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python314Packages.ngff-zarr
- python314Packages.multiscale-spatial-image
:white_check_mark: 12 packages built:

- python314Packages.itkwasm
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample
- python314Packages.wasmtime
- umple-lsp
- wasmtime
- wasmtime_36
- wasmtime_48

---
### `aarch64-linux`
:white_check_mark: 12 packages built:

- python314Packages.itkwasm
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-downsample
- python314Packages.wasmtime
- python314Packages.itkwasm-image-io-wasi
- wasmtime
- python314Packages.itkwasm-image-io
- wasmtime_48
- wasmtime_36
- umple-lsp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 12 packages built:

- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.wasmtime
- umple-lsp
- wasmtime
- wasmtime_36
- wasmtime_48
