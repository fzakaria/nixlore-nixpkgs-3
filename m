From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] qui: 1.38.0 -> 1.39.0
Date: Tue, 22 Dec 2026 07:28:54 +0000
Message-ID: <605704.c7941399224@nixpkgs.nixlore.dev>
In-Reply-To: <605704@nixpkgs.nixlore.dev>
References: <605704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605704#issuecomment-7941399224
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605704 --tests`
Commit: [`50c0ba13007d304a1bf538a1ecc8fb1aa16c3eec`](https://github.com/NixOS/nixpkgs/commit/50c0ba13007d304a1bf538a1ecc8fb1aa16c3eec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50c0ba13007d304a1bf538a1ecc8fb1aa16c3eec..pull/605704/head))
Merge: [`f7b9241e01050c407f9ed510022167bf8029f486`](https://github.com/NixOS/nixpkgs/commit/f7b9241e01050c407f9ed510022167bf8029f486)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/50988333114/attempts/2

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- qui.tests.testService
:white_check_mark: 1 package built:

- qui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- qui
:grey_question: 1 package not supported on this runner:

- qui.tests.testService

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- qui
:grey_question: 1 package not supported on this runner:

- qui.tests.testService
