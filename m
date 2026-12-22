From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] hydra: 0-unstable-2026-12-16 -> 0-unstable-2026-12-21
Date: Tue, 22 Dec 2026 10:23:17 +0000
Message-ID: <605933.c7947040219@nixpkgs.nixlore.dev>
In-Reply-To: <605933@nixpkgs.nixlore.dev>
References: <605933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605933#issuecomment-7947040219
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605933 --tests`
Commit: `6ecb4f0d2c97382b87fa8d034301f6010cfc5023`

---
### `x86_64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ws.tests.hydra, hydra-ad-hoc.tests.hydra)

  ✅ 6 packages built:

- hydra-queue-runner
- hydra-evaluator
- hydra-builder
- hydra-ws
- hydra-ad-hoc
- hydra

---
### `aarch64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ws.tests.hydra, hydra-ad-hoc.tests.hydra)

  ✅ 6 packages built:

- hydra-builder
- hydra-evaluator
- hydra-ws
- hydra-queue-runner
- hydra-ad-hoc
- hydra

---
### `aarch64-darwin`

  ✅ 1 package built:

- hydra-builder
