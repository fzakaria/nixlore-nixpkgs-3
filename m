From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironcalc: 0.9.1 -> 0.10.0
Date: Thu, 31 Dec 2026 14:22:23 +0000
Message-ID: <609803.c8256509775@nixpkgs.nixlore.dev>
In-Reply-To: <609803@nixpkgs.nixlore.dev>
References: <609803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609803#issuecomment-8256509775
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 6ee93eda4c7f129830b950c3c15b6af6cc5c9c31 → f0ad84e0f8760e7cd1f2229f5945746b8b9769fe
```sh
npb -s aarch64-darwin --base 6ee93eda4c7f129830b950c3c15b6af6cc5c9c31 --head 87645c833caa70fc8ac0e6f8b0833750132759bc --patch 87645c833caa70fc8ac0e6f8b0833750132759bc...f0ad84e0f8760e7cd1f2229f5945746b8b9769fe
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

✅ → ✅ · 12 packages (10 unique)
- `ironcalc.tests.frontend`
- `ironcalc.tests.nodejs`
- `ironcalc.tests.python` = `python314Packages.ironcalc`
- `ironcalc.tests.server`
- `ironcalc.tests.tools`
- `ironcalc.tests.wasm`
- `ironcalc.tests.widget` = `ironcalc.tests.workbook`
- `ironcalc.tests.wrapper`
- `ironcalc`
- `python315Packages.ironcalc`
