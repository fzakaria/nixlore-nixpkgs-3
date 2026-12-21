From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] dokieli: 0-unstable-2026-12-10 -> 0-unstable-2026-12-19
Date: Mon, 21 Dec 2026 08:10:37 +0000
Message-ID: <605371.c7905828314@nixpkgs.nixlore.dev>
In-Reply-To: <605371@nixpkgs.nixlore.dev>
References: <605371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605371#issuecomment-7905828314
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605371](https://github.com/NixOS/nixpkgs/pull/605371)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50755815158/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 49158372a16ccd1eb92fb5d0a1dae27703218f6d → 1aa87198ca2755c3127a9df607b6ef3f58aff362 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 49158372a16ccd1eb92fb5d0a1dae27703218f6d --head 1aa87198ca2755c3127a9df607b6ef3f58aff362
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
- `dokieli`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `dokieli`
