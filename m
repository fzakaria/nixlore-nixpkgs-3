From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] sing-box: 1.14.8 -> 1.14.12
Date: Tue, 29 Dec 2026 06:23:20 +0000
Message-ID: <608821.c8176632379@nixpkgs.nixlore.dev>
In-Reply-To: <608821@nixpkgs.nixlore.dev>
References: <608821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608821#issuecomment-8176632379
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608821 --tests`
Commit: [`a1377b09142da847719342777679bd4ac9aaa5f3`](https://github.com/NixOS/nixpkgs/commit/a1377b09142da847719342777679bd4ac9aaa5f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1377b09142da847719342777679bd4ac9aaa5f3..pull/608821/head))
Merge: [`de4296b41fdc67f738be84a5bf530a2d0e9b1b29`](https://github.com/NixOS/nixpkgs/commit/de4296b41fdc67f738be84a5bf530a2d0e9b1b29)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/52463132363/attempts/1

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
