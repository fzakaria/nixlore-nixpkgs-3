From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 5.3.1 -> 5.3.2
Date: Tue, 29 Dec 2026 20:17:19 +0000
Message-ID: <608022.c8198600959@nixpkgs.nixlore.dev>
In-Reply-To: <608022@nixpkgs.nixlore.dev>
References: <608022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608022#issuecomment-8198600959
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608022 --tests`
Commit: [`3a27cc4cc5db33adcb0c19d026222aafa15146bc`](https://github.com/NixOS/nixpkgs/commit/3a27cc4cc5db33adcb0c19d026222aafa15146bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a27cc4cc5db33adcb0c19d026222aafa15146bc..pull/608022/head))
Merge: [`204f04a21dfb2bb1ec5167569e8d0e18db488829`](https://github.com/NixOS/nixpkgs/commit/204f04a21dfb2bb1ec5167569e8d0e18db488829)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/52602047786/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- qbittorrent.tests.testService (qbittorrent-nox.tests.testService)
:white_check_mark: 2 packages built:

- qbittorrent
- qbittorrent-nox

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- qbittorrent-nox
- qbittorrent
:grey_question: 1 package not supported on this runner:

- qbittorrent.tests.testService (qbittorrent-nox.tests.testService)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- qbittorrent
- qbittorrent-nox
