From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riffdiff: fix build with Rust >= 1.100
Date: Fri, 25 Dec 2026 20:12:23 +0000
Message-ID: <607359.c8075418670@nixpkgs.nixlore.dev>
In-Reply-To: <607359@nixpkgs.nixlore.dev>
References: <607359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607359#issuecomment-8075418670
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2df9f8ae8e155fe62261fb0134d4fb440530d5e8 → d39725a9b6398268085b7d7baf4cf3a72f683e8d
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 2df9f8ae8e155fe62261fb0134d4fb440530d5e8 --head 5a58e4223f2b67e5e227577aa1f10e51b9e71104 --patch 5a58e4223f2b67e5e227d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `riffdiff.tests.version`

❌ → ✅ · 1 package
- `riffdiff`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `riffdiff.tests.version`

❌ → ✅ · 1 package
- `riffdiff`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `riffdiff.tests.version`

❌ → ✅ · 1 package
- `riffdiff`
