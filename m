From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: fix build with cargo 1.100
Date: Sun, 27 Dec 2026 17:55:05 +0000
Message-ID: <608070.c8126753050@nixpkgs.nixlore.dev>
In-Reply-To: <608070@nixpkgs.nixlore.dev>
References: <608070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608070#issuecomment-8126753050
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9fdaf85cdddb945ada12e188faee8b9a635082c → 744b0b31bd4afadd8373940b5a469712d3648516
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f9fdaf85cdddb945ada12e188faee8b9a635082c --head 744b0b31bd4afadd8373940b5a469712d3648516
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 2 packages
- `python314Packages.multiscale-spatial-image`
- `python314Packages.ngff-zarr`

🚫 → ✅ · 10 packages (9 unique)
- `python314Packages.itkwasm-downsample-emscripten`
- `python314Packages.itkwasm-downsample-wasi`
- `python314Packages.itkwasm-downsample`
- `python314Packages.itkwasm-image-io-emscripten`
- `python314Packages.itkwasm-image-io-wasi`
- `python314Packages.itkwasm-image-io`
- `python314Packages.itkwasm`
- `python314Packages.wasmtime` = `wasmtime.tests.python3-wasmtime`
- `umple-lsp`

❌ → ✅ · 3 packages
- `wasmtime_36`
- `wasmtime_48`
- `wasmtime`

### `aarch64-linux`

🚫 → ✅ · 10 packages (9 unique)
- `python314Packages.itkwasm-downsample-emscripten`
- `python314Packages.itkwasm-downsample-wasi`
- `python314Packages.itkwasm-downsample`
- `python314Packages.itkwasm-image-io-emscripten`
- `python314Packages.itkwasm-image-io-wasi`
- `python314Packages.itkwasm-image-io`
- `python314Packages.itkwasm`
- `python314Packages.wasmtime` = `wasmtime.tests.python3-wasmtime`
- `umple-lsp`

❌ → ✅ · 3 packages
- `wasmtime_36`
- `wasmtime_48`
- `wasmtime`

### `aarch64-darwin`

🚫 → ✅ · 10 packages (9 unique)
- `python314Packages.itkwasm-downsample-emscripten`
- `python314Packages.itkwasm-downsample-wasi`
- `python314Packages.itkwasm-downsample`
- `python314Packages.itkwasm-image-io-emscripten`
- `python314Packages.itkwasm-image-io-wasi`
- `python314Packages.itkwasm-image-io`
- `python314Packages.itkwasm`
- `python314Packages.wasmtime` = `wasmtime.tests.python3-wasmtime`
- `umple-lsp`

❌ → ✅ · 3 packages
- `wasmtime_36`
- `wasmtime_48`
- `wasmtime`
