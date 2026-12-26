From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.podman: fix URL comparison in tests
Date: Sat, 26 Dec 2026 19:42:23 +0000
Message-ID: <607418.c8101660405@nixpkgs.nixlore.dev>
In-Reply-To: <607418@nixpkgs.nixlore.dev>
References: <607418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607418#issuecomment-8101660405
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1e5cc46be732b0bc593f2f745fd7eb3796722b20 → 31234f6ea118821fcbf19f083a0c39a2143194cd
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 1e5cc46be732b0bc593f2f745fd7eb3796722b20 --head e4310ee9a3148ab9ee2f0aa2442cf1c558ac5e09 --patch e4310ee9a3148ab9ee2f0aa2442cf1c558ac5e09...31234f6ea118821fcbf19f083a0c39a2143194cd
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
- `litellm.tests.litellm`
- `litellm`

🚫 → ✅ · 3 packages
- `apx-gui`
- `kolla`
- `python314Packages.llm-sandbox`

❌ → ✅ · 1 package
- `python314Packages.podman`

### `aarch64-linux`

🚫 → 🚫 · 2 packages
- `litellm.tests.litellm`
- `litellm`

🚫 → ✅ · 3 packages
- `apx-gui`
- `kolla`
- `python314Packages.llm-sandbox`

❌ → ✅ · 1 package
- `python314Packages.podman`

### `aarch64-darwin`

🚫 → 🚫 · 2 packages
- `litellm.tests.litellm`
- `litellm`

🚫 → ✅ · 2 packages
- `kolla`
- `python314Packages.llm-sandbox`

❌ → ✅ · 1 package
- `python314Packages.podman`
