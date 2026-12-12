From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: 2.31.0 -> 2.32.0
Date: Sat, 12 Dec 2026 01:56:44 +0000
Message-ID: <601059.r6309575909@nixpkgs.nixlore.dev>
In-Reply-To: <601059@nixpkgs.nixlore.dev>
References: <601059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601059#pullrequestreview-6309575909
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015644.EYnIn7iqaVocjDTsG8oE4BCu0b_lpAie15BueRvBl8Y@z>

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601059`
Commit: `9de4120bd9744f077fffedfebee4bb8cd207b5b5`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- miracle-wm

  ✅ 2 packages built:

- mir
- miriway

(results from custom passthru.tests runner below)

  4 passthru.tests entries checked (3 unique):

- mir.passthru.tests

- miracle-wm (entry fails to evaluate)
- miriway (vm-test-run-miriway)
- pkg-config (check-meta-pkg-config-modules-for-mir-2.32.0)

- miriway.passthru.tests.miriway (vm-test-run-miriway)

---
---

~~If someone cares enough about `miracle-wm` to be bothered by this, I invite them to pick up its maintenance. I'm not touching it anymore…~~ Automatic bump was enough to fix it for now. Sure…

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
