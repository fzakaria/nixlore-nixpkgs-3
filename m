From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] python3Packages.pytango: 10.3.2 -> 10.3.3
Date: Sun, 20 Dec 2026 06:15:41 +0000
Message-ID: <604529.c7881742086@nixpkgs.nixlore.dev>
In-Reply-To: <604529@nixpkgs.nixlore.dev>
References: <604529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604529#issuecomment-7881742086
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#604529](https://github.com/NixOS/nixpkgs/pull/604529)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50588888508/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f8eddf4d7ef85a601ef7036a0c4f6034d6993c20 → 9c3c23bb0cc28e16fbd0bdd554c827c4307e6efa (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base f8eddf4d7ef85a601ef7036a0c4f6034d6993c20 --head 9c3c23bb0cc28e16fbd0bdd554c827c4307e6efa
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 6 packages
- `python313Packages.pluto`
- `python313Packages.pytango`
- `python313Packages.quango`
- `python314Packages.pluto`
- `python314Packages.pytango`
- `python314Packages.quango`

---

---
### `x86_64-linux`

✅ → ✅ · 6 packages
- `python313Packages.pluto`
- `python313Packages.pytango`
- `python313Packages.quango`
- `python314Packages.pluto`
- `python314Packages.pytango`
- `python314Packages.quango`
