From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl: fix build
Date: Sun, 27 Dec 2026 17:13:24 +0000
Message-ID: <608069.c8125921610@nixpkgs.nixlore.dev>
In-Reply-To: <608069@nixpkgs.nixlore.dev>
References: <608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608069#issuecomment-8125921610
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227171324.zmohOYO717OSXEm9MXG-MN-NbvBSqxHDulMrg4hZQwc@z>

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9fdaf85cdddb945ada12e188faee8b9a635082c → 23aac9562fcbf15dda8abf9e3191896eb33043d9
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base f9fdaf85cdddb945ada12e188faee8b9a635082c --head 23aac9562fcbf15dda8abf9e3191896eb33043d9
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
- `rtl`

### `aarch64-linux`

❌ → ❌ · 1 package
- `rtl`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `rtl`
