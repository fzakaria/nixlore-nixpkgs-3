From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Mon, 14 Dec 2026 22:15:48 +0000
Message-ID: <602453.c7715707636@nixpkgs.nixlore.dev>
In-Reply-To: <602453@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#issuecomment-7715707636
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214221548.Ed5gD2o0qmCUR19JLRkmoq6npJZbukFBJe2AuAmQiT8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 602453`
Commit: [`1c3d14dee7710627fec15d80c537b053cd5e98bd`](https://github.com/NixOS/nixpkgs/commit/1c3d14dee7710627fec15d80c537b053cd5e98bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c3d14dee7710627fec15d80c537b053cd5e98bd..pull/602453/head))
Merge: [`63dcf16479c27fa5393a2730330bc33ff8584468`](https://github.com/NixOS/nixpkgs/commit/63dcf16479c27fa5393a2730330bc33ff8584468)

Triggered by @dmfrpro (45668671)
Logs: https://github.com/dmfrpro/nixpkgs-review-gha/actions/runs/49388351626/attempts/6

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- mink-idl-compiler
- qcomtee

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 3 packages built:

- mink-idl-compiler
- minkipc
- qcomtee

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mink-idl-compiler
