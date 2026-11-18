From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Wed, 18 Nov 2026 20:59:26 +0000
Message-ID: <587419.c6991472252@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-6991472252
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118205926.Pe5A8-cKx0N5sxMQmFibVc8htGFxeYuu-IaC9xMlZhw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587419`
Commit: `f40253626aa8907eb683471468959e3562fcec07`

---
### `x86_64-linux`

  ⏩ 11 packages present in ofBorg's evaluation, but not found in the checkout:

- lean
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.mathlib__archive
- leanPackages.plausible
- leanPackages.proofwidgets

  ✅ 13 packages built:

- lean4Packages.Cli
- lean4 (lean4Packages.lean4)
- lean4Packages.Qq
- lean4Packages.aesop
- lean4Packages.batteries
- lean4Packages.importGraph
- lean4Packages.plausible
- lean4Packages.LeanSearchClient
- leangz
- lean4Packages.proofwidgets
- lean4Packages.mathlib__archive
- tests.lake.weak-minimax
- nixpkgs-manual
