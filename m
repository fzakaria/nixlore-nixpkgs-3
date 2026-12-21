From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2026-12-16 -> 0-unstable-2026-12-21
Date: Mon, 21 Dec 2026 21:14:31 +0000
Message-ID: <605706.c7926790144@nixpkgs.nixlore.dev>
In-Reply-To: <605706@nixpkgs.nixlore.dev>
References: <605706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605706#issuecomment-7926790144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605706 --tests`
Commit: `554a0a80325ce4baa1af11b6925dbacdd9bfdc0d`

---
### `x86_64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ws.tests.hydra)

  ✅ 6 packages built:

- hydra-evaluator
- hydra-builder
- hydra-ws
- hydra-queue-runner
- hydra-ad-hoc
- hydra

---
### `aarch64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ad-hoc.tests.hydra, hydra-ws.tests.hydra, hydra-queue-runner.tests.hydra, hydra-evaluator.tests.hydra)

  ✅ 6 packages built:

- hydra-ws
- hydra-ad-hoc
- hydra-evaluator
- hydra-queue-runner
- hydra-builder
- hydra

---
### `aarch64-darwin`

  ✅ 1 package built:

- hydra-builder
