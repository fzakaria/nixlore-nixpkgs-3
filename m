From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsv: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:42:18 +0000
Message-ID: <602565.c7717727628@nixpkgs.nixlore.dev>
In-Reply-To: <602565@nixpkgs.nixlore.dev>
References: <602565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602565#issuecomment-7717727628
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214234218.1XG42sa51KLR1zV8VNKeBWOwP1_ZelpZpDjtSKsZlAY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602565 --package libsv --package libsv.tests`
Commit: `33ce504457bcd039ae17409920312e15307224b2`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- libsv.tests.pkg-config

  ✅ 1 package built:

- libsv

---

libsv.tests.pkg-config
<pre>checking pkg-config module libsv in /nix/store/mmgrc48vdgajbf3r476xwy4d93k8bvac-libsv-1.2
❌ pkg-config module libsv exists at version 1.0.0 != 1.2 (drv version)
1 version mismatches</pre>
