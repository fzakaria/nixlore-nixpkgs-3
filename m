From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix build
Date: Sat, 26 Dec 2026 19:35:15 +0000
Message-ID: <607564.c8101523527@nixpkgs.nixlore.dev>
In-Reply-To: <607564@nixpkgs.nixlore.dev>
References: <607564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607564#issuecomment-8101523527
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 0e9c4f5f1d61de3900a7fc1ff9ac738ee1ad79d0 → ec1ad2801497abfa6e3ed422dda8fb6ef376446b
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 0e9c4f5f1d61de3900a7fc1ff9ac738ee1ad79d0 --head fe26bfef8c0855b6797f103d4354c25645fef303 --patch fe26bfef8c0855b6797f103d4354c25645fef303...ec1ad2801497abfa6e3ed422dda8fb6ef376446b
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 2 packages
- `nominatim.tests.nominatim`
- `nominatim.tests.version`

❌ → ✅ · 1 package
- `nominatim`

### `aarch64-linux`

🚫 → ✅ · 2 packages
- `nominatim.tests.nominatim`
- `nominatim.tests.version`

❌ → ✅ · 1 package
- `nominatim`

### `aarch64-darwin`

🚫 → 🚫 · 2 packages
- `nominatim.tests.version`
- `nominatim`

🚫 → ❔ · 1 package
- `nominatim.tests.nominatim`
