From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-error-reporting: set pytest-asyncio fixture loop
Date: Sat, 26 Dec 2026 20:54:54 +0000
Message-ID: <607410.c8103053480@nixpkgs.nixlore.dev>
In-Reply-To: <607410@nixpkgs.nixlore.dev>
References: <607410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607410#issuecomment-8103053480
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ec2c7280665e330f8ad7d546560ce74f7c69ee8c → e07af6b2c2d849557f471a23d013419204c6a794
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base ec2c7280665e330f8ad7d546560ce74f7c69ee8c --head 025a8f7940ed01c47307b753b14a0d0d148e4e8f --patch 025a8f7940ed01c47307b753b14a0d0d148e4e8f...e07af6b2c2d849557f471a23d013419204c6a794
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
- `weblate.tests.weblate`
- `weblate`

❌ → ✅ · 1 package
- `python314Packages.google-cloud-error-reporting`

### `aarch64-linux`

🚫 → 🚫 · 2 packages
- `weblate.tests.weblate`
- `weblate`

❌ → ✅ · 1 package
- `python314Packages.google-cloud-error-reporting`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `python314Packages.google-cloud-error-reporting`
