From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: 45.39.3 -> 45.57.0
Date: Tue, 29 Dec 2026 19:06:49 +0000
Message-ID: <608993.c8196689254@nixpkgs.nixlore.dev>
In-Reply-To: <608993@nixpkgs.nixlore.dev>
References: <608993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608993#issuecomment-8196689254
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608993 --tests`
Commit: [`32925f488e669426e844d119bf812998a17c593f`](https://github.com/NixOS/nixpkgs/commit/32925f488e669426e844d119bf812998a17c593f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32925f488e669426e844d119bf812998a17c593f..pull/608993/head))
Merge: [`ae3c123e9481961429ff495750bd557ef31f4af9`](https://github.com/NixOS/nixpkgs/commit/ae3c123e9481961429ff495750bd557ef31f4af9)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/52591108660/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- renovate
- renovate.tests.vm-test

---
### `aarch64-linux`

  :x: 1 package failed to build:

- renovate

  :grey_question: 1 package not supported on this runner:

- renovate.tests.vm-test

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- renovate

  :grey_question: 1 package not supported on this runner:

- renovate.tests.vm-test
