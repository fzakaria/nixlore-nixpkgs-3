From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[Backport_release-26.11]_ocamlPackages.{camlpdf?= =?utf-8?q?,cpdf}:_2.9.3_=E2=86=92_2.9.4?=
Date: Mon, 21 Dec 2026 08:06:17 +0000
Message-ID: <605374.c7905732364@nixpkgs.nixlore.dev>
In-Reply-To: <605374@nixpkgs.nixlore.dev>
References: <605374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605374#issuecomment-7905732364
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605374](https://github.com/NixOS/nixpkgs/pull/605374)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50755753080/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ae44fe242dea339f888cfca610b0b3470c310479 → d4301bb0e789dbaf7a8dcfc10e7da20613f18484 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ae44fe242dea339f888cfca610b0b3470c310479 --head d4301bb0e789dbaf7a8dcfc10e7da20613f18484
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 5 packages (3 unique)
- `ocamlPackages.camlpdf` = `ocamlPackages_latest.camlpdf`
- `ocamlPackages.cpdf` = `ocamlPackages_latest.cpdf`
- `satysfi`

---

---
### `x86_64-linux`

✅ → ✅ · 5 packages (3 unique)
- `ocamlPackages.camlpdf` = `ocamlPackages_latest.camlpdf`
- `ocamlPackages.cpdf` = `ocamlPackages_latest.cpdf`
- `satysfi`
