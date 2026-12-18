From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] shadow: 4.20.4 -> 4.20.5
Date: Fri, 18 Dec 2026 15:35:49 +0000
Message-ID: <603029.c7845171681@nixpkgs.nixlore.dev>
In-Reply-To: <603029@nixpkgs.nixlore.dev>
References: <603029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603029#issuecomment-7845171681
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 8f94a52365ea93d3e8c297a755eb48563ad75a1f → 460b58503c021b10ac2fa3d6965d60ba94f4b609
```sh
npb --no-merge -p shadow -s x86_64-linux -s aarch64-linux --base 8f94a52365ea93d3e8c297a755eb48563ad75a1f --head 8f94a52365ea93d3e8c297a755eb48563ad75a1f --patch 8f94a52365ea93d3e8c297a755eb48563ad75a1f...460b58503c021b10ac2fa3d6965d60ba94f4b609
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `shadow.tests.shadow.login`
- `shadow.tests.shadow.system`
- `shadow`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `shadow.tests.shadow.login`
- `shadow.tests.shadow.system`
- `shadow`
