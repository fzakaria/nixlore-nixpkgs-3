From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibsrtp: 1.0.0 -> 1.2.0
Date: Wed, 30 Dec 2026 01:59:58 +0000
Message-ID: <608715.c8206777565@nixpkgs.nixlore.dev>
In-Reply-To: <608715@nixpkgs.nixlore.dev>
References: <608715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608715#issuecomment-8206777565
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · c0eafb79b26b6750abc8e131123b2c407ecdcc4b → e132952b7add9751d1a64e6d51d778d6cd29d4a6
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base c0eafb79b26b6750abc8e131123b2c407ecdcc4b --head a84ff6f06225dee73380d3141f4eb946d92c08b7 --patch a84ff6f06225dee73380d3141f4eb946d92c08b7...e132952b7add9751d1a64e6d51d778d6cd29d4a6
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `home-assistant-custom-components.spook`
- `vwsfriend`

🚫 → 🚫 · 2 packages (1 unique)
- `tests.home-assistant-components.homekit.tests.nixos` = `tests.home-assistant-components.litterrobot.tests.nixos`

✅ → ✅ · 10 packages (8 unique)
- `python314Packages.aiortc`
- `python314Packages.hap-python`
- `python314Packages.pylibsrtp`
- `python314Packages.pylitterbot`
- `python315Packages.hap-python`
- `python315Packages.pylibsrtp`
- `tests.home-assistant-components.homekit` = `tests.home-assistant-components.litterrobot.tests.components.homekit`
- `tests.home-assistant-components.litterrobot` = `tests.home-assistant-components.homekit.tests.components.litterrobot`

### `aarch64-linux`

❌ → ❌ · 2 packages
- `home-assistant-custom-components.spook`
- `vwsfriend`

🚫 → 🚫 · 2 packages (1 unique)
- `tests.home-assistant-components.homekit.tests.nixos` = `tests.home-assistant-components.litterrobot.tests.nixos`

✅ → ✅ · 10 packages (8 unique)
- `python314Packages.aiortc`
- `python314Packages.hap-python`
- `python314Packages.pylibsrtp`
- `python314Packages.pylitterbot`
- `python315Packages.hap-python`
- `python315Packages.pylibsrtp`
- `tests.home-assistant-components.homekit` = `tests.home-assistant-components.litterrobot.tests.components.homekit`
- `tests.home-assistant-components.litterrobot` = `tests.home-assistant-components.homekit.tests.components.litterrobot`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `vwsfriend`

✅ → ✅ · 6 packages
- `python314Packages.aiortc`
- `python314Packages.hap-python`
- `python314Packages.pylibsrtp`
- `python314Packages.pylitterbot`
- `python315Packages.hap-python`
- `python315Packages.pylibsrtp`
