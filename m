From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Mon, 21 Dec 2026 19:02:15 +0000
Message-ID: <501051.c7923264771@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#issuecomment-7923264771
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 501051 --package nixosTests.yamtrack --package python3Packages.django-decorator-include --package python3Packages.django-select2 --package yamtrack`
Commit: [`ca440e49083dc7dca9058411b72f3d699ac0a5e1`](https://github.com/NixOS/nixpkgs/commit/ca440e49083dc7dca9058411b72f3d699ac0a5e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca440e49083dc7dca9058411b72f3d699ac0a5e1..pull/501051/head))
Merge: [`c617a0de452ed49c389d8aea2507c96c5a6add1c`](https://github.com/NixOS/nixpkgs/commit/c617a0de452ed49c389d8aea2507c96c5a6add1c)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/50870774047/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.yamtrack

  :white_check_mark: 3 packages built:

- python3Packages.django-decorator-include
- python3Packages.django-select2
- yamtrack

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python3Packages.django-decorator-include
- python3Packages.django-select2
- yamtrack

  :grey_question: 1 package not supported on this runner:

- nixosTests.yamtrack
