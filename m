From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circus: fix build
Date: Sun, 27 Dec 2026 16:09:22 +0000
Message-ID: <607744.c8124630707@nixpkgs.nixlore.dev>
In-Reply-To: <607744@nixpkgs.nixlore.dev>
References: <607744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607744#issuecomment-8124630707
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9fdaf85cdddb945ada12e188faee8b9a635082c → e24343bb31d0632242de30a78976d5722ea99d1c
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f9fdaf85cdddb945ada12e188faee8b9a635082c --head e24343bb31d0632242de30a78976d5722ea99d1c
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 2 packages (1 unique)
- `circus` = `python314Packages.circus`

### `aarch64-linux`

❌ → ✅ · 2 packages (1 unique)
- `circus` = `python314Packages.circus`

### `aarch64-darwin`

❌ → ✅ · 2 packages (1 unique)
- `circus` = `python314Packages.circus`
