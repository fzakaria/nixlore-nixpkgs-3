From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 159.0.8154.58 -> 159.0.8154.107
Date: Tue, 15 Dec 2026 22:50:57 +0000
Message-ID: <602983.c7752482039@nixpkgs.nixlore.dev>
In-Reply-To: <602983@nixpkgs.nixlore.dev>
References: <602983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602983#issuecomment-7752482039
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 0c903b320ec5a9fd16303b897e7a0b92a6b36ffd → c6c8e94ce18dd6f8e9142a793026bfc87d3ffb4e
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 0c903b320ec5a9fd16303b897e7a0b92a6b36ffd --head 0c903b320ec5a9fd16303b897e7a0b92a6b36ffd --patch 0c903b320ec5a9fd16303b897e7a0b92a6b36ffd...c6c8e94ce18dd6f8e9142a793026bfc87d3ffb4e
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
