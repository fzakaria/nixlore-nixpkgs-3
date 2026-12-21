From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2026-12-10 -> 0-unstable-2026-12-19
Date: Mon, 21 Dec 2026 07:29:44 +0000
Message-ID: <605265.c7904976572@nixpkgs.nixlore.dev>
In-Reply-To: <605265@nixpkgs.nixlore.dev>
References: <605265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605265#issuecomment-7904976572
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605265](https://github.com/NixOS/nixpkgs/pull/605265)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50750068743/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 25c19369144508eebc5202b81812c6570b359993 → 113b472d4d5635fba1f6869b2e58c5a3dcfb4730 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 25c19369144508eebc5202b81812c6570b359993 --head 113b472d4d5635fba1f6869b2e58c5a3dcfb4730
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
