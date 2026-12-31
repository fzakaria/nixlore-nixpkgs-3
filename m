From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxstream: fix build on Darwin
Date: Thu, 31 Dec 2026 20:15:21 +0000
Message-ID: <607718.c8264441278@nixpkgs.nixlore.dev>
In-Reply-To: <607718@nixpkgs.nixlore.dev>
References: <607718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607718#issuecomment-8264441278
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · c1cadaf0f7a4d936ef891d301f63febeddeeb1b8 → 4e7604256f346c5a5a8e9f95880cb50ddf7b5226
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base c1cadaf0f7a4d936ef891d301f63febeddeeb1b8 --head 4e7604256f346c5a5a8e9f95880cb50ddf7b5226
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

🚫 → 🚫 · 4 packages
- `ramalama.tests.mlx`
- `ramalama.tests.nocontainer`
- `ramalama.tests.withoutPodman`
- `ramalama`

🚫 → ✅ · 15 packages (14 unique)
- `ansible-builder` = `python314Packages.ansible-builder`
- `ansible-navigator`
- `colima.tests.version`
- `colima`
- `krunkit`
- `libkrun-efi.tests.withoutGpu`
- `libkrun-efi`
- `out-of-tree`
- `podman-desktop`
- `podman`
- `python315Packages.ansible-builder`
- `rutabaga_gfx`
- `sh4d0wup`
- `snouty`

❌ → ✅ · 1 package
- `gfxstream`
