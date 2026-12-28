From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorpcx: fix build
Date: Mon, 28 Dec 2026 18:11:00 +0000
Message-ID: <608067.c8159687879@nixpkgs.nixlore.dev>
In-Reply-To: <608067@nixpkgs.nixlore.dev>
References: <608067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608067#issuecomment-8159687879
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9fdaf85cdddb945ada12e188faee8b9a635082c → cca7ae6d79fe40e828e795d09b4aeeecddf99111
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f9fdaf85cdddb945ada12e188faee8b9a635082c --head cca7ae6d79fe40e828e795d09b4aeeecddf99111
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
- `blockstream-electrs`
- `electrum`

🚫 → ✅ · 2 packages
- `charge-lnd`
- `python314Packages.electrum-aionostr`

❌ → ✅ · 1 package
- `python314Packages.aiorpcx`

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `electrum`

🚫 → ✅ · 2 packages
- `charge-lnd`
- `python314Packages.electrum-aionostr`

❌ → ✅ · 1 package
- `python314Packages.aiorpcx`

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `electrum`

🚫 → ✅ · 2 packages
- `charge-lnd`
- `python314Packages.electrum-aionostr`

❌ → ✅ · 2 packages
- `python314Packages.aiorpcx`
- `python315Packages.aiorpcx`
