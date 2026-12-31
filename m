From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.11] radicle-node{,-unstable}: 1.11.0 -> 1.12.0
Date: Thu, 31 Dec 2026 00:06:47 +0000
Message-ID: <609611.c8238850940@nixpkgs.nixlore.dev>
In-Reply-To: <609611@nixpkgs.nixlore.dev>
References: <609611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609611#issuecomment-8238850940
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609611 --tests`
Commit: `c7a696b2c794ae1a0e7fe9b5fc1b1f8d511f19fd`

---
### `x86_64-linux`

  ✅ 3 tests built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-ci-broker.tests.radicle-ci-broker, radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

  ✅ 5 packages built:

- radicle-node (radicle-node-unstable)
- radicle-job
- radicle-ci-broker
- radicle-native-ci
- radicle-desktop

---
### `aarch64-linux`

  ✅ 3 tests built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

  ✅ 5 packages built:

- radicle-node (radicle-node-unstable)
- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-desktop

---
### `aarch64-darwin`

  ✅ 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)

  ✅ 5 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-desktop
