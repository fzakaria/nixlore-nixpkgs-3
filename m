From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] autobrr: 1.94.0 -> 1.95.0
Date: Sat, 02 Jan 2027 04:49:18 +0000
Message-ID: <610429.c8299175499@nixpkgs.nixlore.dev>
In-Reply-To: <610429@nixpkgs.nixlore.dev>
References: <610429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610429#issuecomment-8299175499
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 610429 --tests`
Commit: [`4703a2b2a994cce36e7b05b3346ac0d6de43e2a5`](https://github.com/NixOS/nixpkgs/commit/4703a2b2a994cce36e7b05b3346ac0d6de43e2a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4703a2b2a994cce36e7b05b3346ac0d6de43e2a5..pull/610429/head))
Merge: [`e1cc07723744c031698ddbce06b2b770ab8dff62`](https://github.com/NixOS/nixpkgs/commit/e1cc07723744c031698ddbce06b2b770ab8dff62)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/53248862555/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- autobrr.tests.autobrr
:white_check_mark: 1 package built:

- autobrr

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- autobrr
:grey_question: 1 package not supported on this runner:

- autobrr.tests.autobrr

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- autobrr
:grey_question: 1 package not supported on this runner:

- autobrr.tests.autobrr
