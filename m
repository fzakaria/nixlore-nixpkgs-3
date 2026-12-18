From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] google-chrome: 159.0.8154.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 16:35:45 +0000
Message-ID: <604284.c7846769929@nixpkgs.nixlore.dev>
In-Reply-To: <604284@nixpkgs.nixlore.dev>
References: <604284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604284#issuecomment-7846769929
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 664370ece212ec0003f8f587103cf74d61f29ea5 → c7b8919018be446b8ef0889c27d21445e7a3f720
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 664370ece212ec0003f8f587103cf74d61f29ea5 --head 664370ece212ec0003f8f587103cf74d61f29ea5 --patch 664370ece212ec0003f8f587103cf74d61f29ea5...c7b8919018be446b8ef0889c27d21445e7a3f720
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
