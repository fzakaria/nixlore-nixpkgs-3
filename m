From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] hydra: 0-unstable-2026-12-10 -> 0-unstable-2026-12-16
Date: Wed, 16 Dec 2026 23:54:52 +0000
Message-ID: <603452.c7789762851@nixpkgs.nixlore.dev>
In-Reply-To: <603452@nixpkgs.nixlore.dev>
References: <603452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603452#issuecomment-7789762851
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603452 --tests`
Commit: `cc901a319bf273069d47a26a083058eec74f1539`

---
### `x86_64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ad-hoc.tests.hydra, hydra-queue-runner.tests.hydra, hydra-ws.tests.hydra)

  ✅ 6 packages built:

- hydra-ws
- hydra-queue-runner
- hydra-evaluator
- hydra-builder
- hydra-ad-hoc
- hydra

---
### `aarch64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ws.tests.hydra, hydra-evaluator.tests.hydra, hydra-ad-hoc.tests.hydra)

  ✅ 6 packages built:

- hydra-evaluator
- hydra-queue-runner
- hydra-builder
- hydra-ws
- hydra-ad-hoc
- hydra

---
### `aarch64-darwin`

  ✅ 1 package built:

- hydra-builder
