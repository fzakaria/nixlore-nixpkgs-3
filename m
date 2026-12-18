From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-12-22
Date: Fri, 18 Dec 2026 08:35:58 +0000
Message-ID: <572778.c7835134891@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778#issuecomment-7835134891
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218083558.HZmmG7FeAMpj0WOQnVKlgPX2nvPD4Nc8rh9468LvXPM@z>

## :x: `npb` result for [#572778](https://github.com/NixOS/nixpkgs/pull/572778)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50256344556/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · bfadd2e41f9548b1dbd85da0cbbef2d58b472082 → f6ce1999ce5a6ff5fb7dc0ecaea325c306090c82 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base bfadd2e41f9548b1dbd85da0cbbef2d58b472082 --head f6ce1999ce5a6ff5fb7dc0ecaea325c306090c82
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ❌ · 1 package
- `dutctl.tests`

✅ → ✅ · 1 package
- `dutctl`

---

---
### `x86_64-linux`

✅ → ❌ · 1 package
- `dutctl.tests`

✅ → ✅ · 1 package
- `dutctl`
