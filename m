From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] sing-box: 1.14.7 -> 1.14.8
Date: Tue, 29 Dec 2026 06:00:51 +0000
Message-ID: <608808.c8176144471@nixpkgs.nixlore.dev>
In-Reply-To: <608808@nixpkgs.nixlore.dev>
References: <608808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608808#issuecomment-8176144471
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608808 --tests`
Commit: [`1c0bc3f834f35d84977c0855ab048d2de42e4240`](https://github.com/NixOS/nixpkgs/commit/1c0bc3f834f35d84977c0855ab048d2de42e4240) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c0bc3f834f35d84977c0855ab048d2de42e4240..pull/608808/head))
Merge: [`ef502e702dcd9a54076444e485f38eef4ee6eee4`](https://github.com/NixOS/nixpkgs/commit/ef502e702dcd9a54076444e485f38eef4ee6eee4)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/52459965761/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box
:grey_question: 1 package not supported on this runner:

- sing-box.tests.sing-box
