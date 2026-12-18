From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pylibacl: 0.7.3 -> 0.8.0
Date: Fri, 18 Dec 2026 10:28:10 +0000
Message-ID: <604107.c7837676377@nixpkgs.nixlore.dev>
In-Reply-To: <604107@nixpkgs.nixlore.dev>
References: <604107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604107#issuecomment-7837676377
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#604107](https://github.com/NixOS/nixpkgs/pull/604107)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50275894901/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 65eb235809627158dade6996c6fe63d349355b14 → 49c131d22ad80265be12f6ac15ee5247d6689733 (`x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -p datalad -p python314Packages.datalad -p python314Packages.datalad-core -p datalad-gooey -p python314Packages.datalad-gooey -p python314Packages.datalad-next -p python314Packages.heudiconv -s x86_64-linux --base 65eb235809627158dade6996c6fe63d349355b14 --head 49c131d22ad80265be12f6ac15ee5247d6689733
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---

---
### `x86_64-linux`

✅ → ❌ · 2 packages
- `datalad`
- `python314Packages.datalad`

✅ → 🚫 · 5 packages
- `datalad-gooey`
- `python314Packages.datalad-core`
- `python314Packages.datalad-gooey`
- `python314Packages.datalad-next`
- `python314Packages.heudiconv`
