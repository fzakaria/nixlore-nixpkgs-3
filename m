From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novywave: init at 0.2.1
Date: Thu, 17 Dec 2026 12:48:49 +0000
Message-ID: <603536.c7806445562@nixpkgs.nixlore.dev>
In-Reply-To: <603536@nixpkgs.nixlore.dev>
References: <603536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603536#issuecomment-7806445562
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#603536](https://github.com/NixOS/nixpkgs/pull/603536)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50049057635/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2ace87242c9552268cebb4715f762fdfbd0deb90 → db5a6c980fd5a92936a6c1d77acab9e4f64ccd3c (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 2ace87242c9552268cebb4715f762fdfbd0deb90 --head db5a6c980fd5a92936a6c1d77acab9e4f64ccd3c
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ✅ · 1 package
- `novywave`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `novywave`
