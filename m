From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 17:46:12 +0000
Message-ID: <604954.c7891495746@nixpkgs.nixlore.dev>
In-Reply-To: <604954@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#issuecomment-7891495746
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 39e990560c8a44dca9d3e07a0e6f9aee42c83265 → 5371b4581a5db7a195aacbbfc5a497e3d0992f9e

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base 39e990560c8a44dca9d3e07a0e6f9aee42c83265 --head 333458edb823bd5aa25a13b7f7ddacad64da5563 --patch 333458edb823bd5aa25a13b7f7ddacad64da5563...5371b4581a5db7a195aacbbfc5a497e3d0992f9e
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ⏩ · 1 package
- `dprint-plugins.mkDprintRustPlugin`

✅ → ✅ · 14 packages
- `dprint-plugins.dprint-plugin-biome`
- `dprint-plugins.dprint-plugin-dockerfile`
- `dprint-plugins.dprint-plugin-json`
- `dprint-plugins.dprint-plugin-jupyter`
- `dprint-plugins.dprint-plugin-mago`
- `dprint-plugins.dprint-plugin-markdown`
- `dprint-plugins.dprint-plugin-oxc`
- `dprint-plugins.dprint-plugin-ruff`
- `dprint-plugins.dprint-plugin-toml`
- `dprint-plugins.dprint-plugin-typescript`
- `dprint-plugins.g-plane-malva`
- `dprint-plugins.g-plane-markup_fmt`
- `dprint-plugins.g-plane-pretty_graphql`
- `dprint-plugins.g-plane-pretty_yaml`
