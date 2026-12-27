From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logdy: fix build
Date: Sun, 27 Dec 2026 16:16:24 +0000
Message-ID: <607980.c8124774092@nixpkgs.nixlore.dev>
In-Reply-To: <607980@nixpkgs.nixlore.dev>
References: <607980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607980#issuecomment-8124774092
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9fdaf85cdddb945ada12e188faee8b9a635082c → 53e6567ad9e058ab30374404b02e55fe42bd59d8
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f9fdaf85cdddb945ada12e188faee8b9a635082c --head 53e6567ad9e058ab30374404b02e55fe42bd59d8
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 1 package
- `logdy`

### `aarch64-linux`

❌ → ✅ · 1 package
- `logdy`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `logdy`
