From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 159.0.8154.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 16:17:56 +0000
Message-ID: <604265.c7846300772@nixpkgs.nixlore.dev>
In-Reply-To: <604265@nixpkgs.nixlore.dev>
References: <604265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604265#issuecomment-7846300772
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · c07e0e3f01bc17f8be24dc6bb4a783472827aa70 → aa0b591b82a06760df983d51d6d8ea292a4b24f9
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base c07e0e3f01bc17f8be24dc6bb4a783472827aa70 --head c07e0e3f01bc17f8be24dc6bb4a783472827aa70 --patch c07e0e3f01bc17f8be24dc6bb4a783472827aa70...aa0b591b82a06760df983d51d6d8ea292a4b24f9
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 4 packages
- `google-chrome.tests.nixos`
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `google-chrome.tests.nixos`
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`
