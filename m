From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] inko: 0.21.1 -> 0.22.0
Date: Fri, 18 Dec 2026 09:06:56 +0000
Message-ID: <604101.c7835801274@nixpkgs.nixlore.dev>
In-Reply-To: <604101@nixpkgs.nixlore.dev>
References: <604101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604101#issuecomment-7835801274
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#604101](https://github.com/NixOS/nixpkgs/pull/604101)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50261414296/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b48a8ae43d7bd285935514c0e571ee2c85879557 → ef0a79e4b80da92907db62b6a157da120a7a4f1e (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base b48a8ae43d7bd285935514c0e571ee2c85879557 --head ef0a79e4b80da92907db62b6a157da120a7a4f1e
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 2 packages
- `inko.tests.simple`
- `inko`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `inko.tests.simple`
- `inko`
