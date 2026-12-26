From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-principal: fix build with flit-core 4.2
Date: Sat, 26 Dec 2026 19:11:26 +0000
Message-ID: <607175.c8101061704@nixpkgs.nixlore.dev>
In-Reply-To: <607175@nixpkgs.nixlore.dev>
References: <607175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607175#issuecomment-8101061704
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · a0be47a3a2cc692f58a653e18ff5562a7304fede → 3447c9dfb9f42a812e4e0e823381490fda6a6c0d
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base a0be47a3a2cc692f58a653e18ff5562a7304fede --head fade8bcf795553e22763dffa1ffb207c7a95e8ca --patch fade8bcf795553e22763dffa1ffb207c7a95e8ca...3447c9dfb9f42a812e4e0e823381490fda6a6c0d
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 2 packages
- `pgadmin4-desktopmode`
- `pgadmin4`

🚫 → 🚫 · 4 packages (3 unique)
- `calibre-web.tests.calibre-web`
- `calibre-web`
- `pgadmin4.tests.pgadmin4` = `pgadmin4-desktopmode.tests.pgadmin4`

🚫 → ✅ · 1 package
- `python314Packages.flask-security`

❌ → ✅ · 1 package
- `python314Packages.flask-principal`

### `aarch64-linux`

🚫 → ❌ · 2 packages
- `pgadmin4-desktopmode`
- `pgadmin4`

🚫 → 🚫 · 4 packages (3 unique)
- `calibre-web.tests.calibre-web`
- `calibre-web`
- `pgadmin4.tests.pgadmin4` = `pgadmin4-desktopmode.tests.pgadmin4`

🚫 → ✅ · 1 package
- `python314Packages.flask-security`

❌ → ✅ · 1 package
- `python314Packages.flask-principal`

### `aarch64-darwin`

🚫 → 🚫 · 5 packages (4 unique)
- `calibre-web`
- `pgadmin4-desktopmode`
- `pgadmin4.tests.pgadmin4` = `pgadmin4-desktopmode.tests.pgadmin4`
- `pgadmin4`

🚫 → ✅ · 1 package
- `python314Packages.flask-security`

❌ → ✅ · 1 package
- `python314Packages.flask-principal`
