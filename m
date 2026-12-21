From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] freediameter: 1.6.0-unstable-2026-11-29 -> 2.0.1-unstable-2026-12-16
Date: Mon, 21 Dec 2026 09:33:34 +0000
Message-ID: <605395.c7907769640@nixpkgs.nixlore.dev>
In-Reply-To: <605395@nixpkgs.nixlore.dev>
References: <605395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605395#issuecomment-7907769640
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605395](https://github.com/NixOS/nixpkgs/pull/605395)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50769573035/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 70c8bebf1bcebaba4697c1f292757ee487d2cbf1 → ebbbddebb8b9a626600943ae55a6ac6f7d5301f7 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 70c8bebf1bcebaba4697c1f292757ee487d2cbf1 --head ebbbddebb8b9a626600943ae55a6ac6f7d5301f7
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 1 package
- `freediameter`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `freediameter`
