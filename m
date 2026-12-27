From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luigi: fix build
Date: Sun, 27 Dec 2026 05:29:13 +0000
Message-ID: <607894.c8112874502@nixpkgs.nixlore.dev>
In-Reply-To: <607894@nixpkgs.nixlore.dev>
References: <607894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607894#issuecomment-8112874502
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 → ed2f0bcf39d8859648d1c4acd718416e78f48e52
```sh
npb -s x86_64-linux -s aarch64-linux --base 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --head 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --patch 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07...ed2f0bcf39d8859648d1c4acd718416e78f48e52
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
- `python314Packages.swh-export`
- `swh`

❌ → ✅ · 3 packages (2 unique)
- `luigi` = `python314Packages.luigi`
- `python315Packages.luigi`

### `aarch64-linux`

🚫 → 🚫 · 2 packages
- `python314Packages.swh-export`
- `swh`

❌ → ✅ · 3 packages (2 unique)
- `luigi` = `python314Packages.luigi`
- `python315Packages.luigi`
