From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] opengist: 1.15.2 -> 1.16.0
Date: Fri, 18 Dec 2026 08:07:02 +0000
Message-ID: <604077.c7834425130@nixpkgs.nixlore.dev>
In-Reply-To: <604077@nixpkgs.nixlore.dev>
References: <604077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604077#issuecomment-7834425130
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#604077](https://github.com/NixOS/nixpkgs/pull/604077)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50251894800/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 88f20e74cf7ce13451f414bbda995a3a220435e0 → 49db45769ba2e43aaddea57dc02c753608c1e91e (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 88f20e74cf7ce13451f414bbda995a3a220435e0 --head 49db45769ba2e43aaddea57dc02c753608c1e91e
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
- `opengist`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `opengist`
