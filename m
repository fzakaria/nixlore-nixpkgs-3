From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: 1.6.0-unstable-2026-11-29 -> 2.0.1-unstable-2026-12-16
Date: Mon, 21 Dec 2026 07:29:09 +0000
Message-ID: <600171.c7904964698@nixpkgs.nixlore.dev>
In-Reply-To: <600171@nixpkgs.nixlore.dev>
References: <600171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600171#issuecomment-7904964698
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#600171](https://github.com/NixOS/nixpkgs/pull/600171)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50750473315/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 918ee7d2f8023e19879007c87076447246d70d5c → 3abdc1ac31f4e0c47e8b11a4aff84e87573550e9 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 918ee7d2f8023e19879007c87076447246d70d5c --head 3abdc1ac31f4e0c47e8b11a4aff84e87573550e9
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
