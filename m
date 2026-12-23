From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.3 -> 1.11.0
Date: Wed, 23 Dec 2026 20:08:34 +0000
Message-ID: <606577.c8007106434@nixpkgs.nixlore.dev>
In-Reply-To: <606577@nixpkgs.nixlore.dev>
References: <606577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606577#issuecomment-8007106434
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 606577 --tests`
Commit: [`1a9a2d681741f453aa45599bd0a7c1bacc203516`](https://github.com/NixOS/nixpkgs/commit/1a9a2d681741f453aa45599bd0a7c1bacc203516) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a9a2d681741f453aa45599bd0a7c1bacc203516..pull/606577/head))
Merge: [`57d101ed8dc0553406abbe17e0f2569740823e75`](https://github.com/NixOS/nixpkgs/commit/57d101ed8dc0553406abbe17e0f2569740823e75)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/51413850217/attempts/1

---
### `x86_64-linux`
:x: 8 packages failed to build:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-desktop
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-linux`
:x: 6 packages failed to build:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-desktop
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:grey_question: 3 packages not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
