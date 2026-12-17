From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.65.0 -> 0.67.1
Date: Thu, 17 Dec 2026 10:44:06 +0000
Message-ID: <603621.c7803354375@nixpkgs.nixlore.dev>
In-Reply-To: <603621@nixpkgs.nixlore.dev>
References: <603621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603621#issuecomment-7803354375
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f7b8f31857606a971e542d5785160c3c3463fc0c → 1c2dc275010f95f335724fafbe87239931fa7b6f

Expand this for more info.
To reproduce this, run:
```sh
npb -s x86_64-linux --base f7b8f31857606a971e542d5785160c3c3463fc0c --head 0098018506905fbc53b003e43c5e90624ccff5bc --patch 0098018506905fbc53b003e43c5e90624ccff5bc...1c2dc275010f95f335724fafbe87239931fa7b6f
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 15 packages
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
- `dprint`
