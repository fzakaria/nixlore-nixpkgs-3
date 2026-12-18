From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 3.1.2 -> 3.2.0
Date: Fri, 18 Dec 2026 20:13:48 +0000
Message-ID: <598664.r6417433759@nixpkgs.nixlore.dev>
In-Reply-To: <598664@nixpkgs.nixlore.dev>
References: <598664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598664#pullrequestreview-6417433759
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598664`
Commit: `da893c9c932e2332baf91cdc9c10a5b480c2e02e`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- animeko

  ✅ 7 packages built:

- libsidplayfp
- sidplayfp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- qmmp
- audacious-plugins
- audacious

(results from custom passthru.tests runner below)

  2 passthru.tests entries checked (2 unique):

- libsidplayfp.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-libsidplayfp-3.2.0)
- sidplayfp.passthru.tests.version (sidplayfp-print-version-test-version)

---

`sidplayfp` works fine.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
