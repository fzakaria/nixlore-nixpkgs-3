From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] google-chrome: 159.0.8154.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 16:34:12 +0000
Message-ID: <604283.c7846730265@nixpkgs.nixlore.dev>
In-Reply-To: <604283@nixpkgs.nixlore.dev>
References: <604283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604283#issuecomment-7846730265
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · bb7a522278fc0848803a539c63ef0149cb08b36a → b70f70f2f76a1fe15707e0784a77ada01a54fc26
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base bb7a522278fc0848803a539c63ef0149cb08b36a --head bb7a522278fc0848803a539c63ef0149cb08b36a --patch bb7a522278fc0848803a539c63ef0149cb08b36a...b70f70f2f76a1fe15707e0784a77ada01a54fc26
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
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`
