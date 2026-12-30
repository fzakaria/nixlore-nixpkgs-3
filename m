From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.11.0 -> 1.12.0; radicle-node-unstable: 1.12.0-rc.4 -> 1.12.0
Date: Wed, 30 Dec 2026 23:12:09 +0000
Message-ID: <609577.c8237628734@nixpkgs.nixlore.dev>
In-Reply-To: <609577@nixpkgs.nixlore.dev>
References: <609577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609577#issuecomment-8237628734
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609577 --tests`
Commit: `b279294ac6571390c5e3299cb492c1210cf4a9f0`

---
### `x86_64-linux`

  ✅ 3 tests built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-ci-broker.tests.radicle-ci-broker, radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

  ✅ 5 packages built:

- radicle-ci-broker
- radicle-native-ci
- radicle-job
- radicle-node (radicle-node-unstable)
- radicle-desktop

---
### `aarch64-linux`

  ✅ 3 tests built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker, radicle-ci-broker.tests.radicle-ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

  ✅ 5 packages built:

- radicle-node (radicle-node-unstable)
- radicle-ci-broker
- radicle-native-ci
- radicle-job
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
