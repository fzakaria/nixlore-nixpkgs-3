From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-brush: init at 2.34.0
Date: Thu, 17 Dec 2026 12:16:49 +0000
Message-ID: <590295.c7805640895@nixpkgs.nixlore.dev>
In-Reply-To: <590295@nixpkgs.nixlore.dev>
References: <590295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590295#issuecomment-7805640895
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217121649.dOGT2ZFZxyLPsWIaZYxqdfphH8FEWdLFS0MY3oN52GY@z>

## :white_check_mark: `npb` result for [#590295](https://github.com/NixOS/nixpkgs/pull/590295)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50049236630/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 7a7b8ebbebe421d28f0fa60122ab662aab66eacf → 058fdc61235b0043f4077d48dabbbfd8213543e0 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 7a7b8ebbebe421d28f0fa60122ab662aab66eacf --head 058fdc61235b0043f4077d48dabbbfd8213543e0
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ⏩ · 1 package
- `open-brush`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `open-brush`
