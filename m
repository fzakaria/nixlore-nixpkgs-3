From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libretro: fix build of 6 more cores on darwin
Date: Mon, 28 Dec 2026 03:01:57 +0000
Message-ID: <608313.c8137394892@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313#issuecomment-8137394892
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Limited to the 6 changed cores and `parallel-launcher` (x86_64-linux only), `retroarch-free` and `retroarch-full` not built.

Command: `nixpkgs-review pr 608313 --extra-nixpkgs-config '{ allowUnfree = true; }' --package libretro.citra --package libretro.melondsds --package libretro.mupen64plus --package libretro.parallel-n64 --package libretro.play --package libretro.scummvm` (plus `--package parallel-launcher` on x86_64-linux)
Commit: `72efb3c2b82f7ab35e1c804738cb989b85737f54`

---
### `x86_64-linux`

  ✅ 7 packages built:

- libretro.mupen64plus
- libretro.parallel-n64
- libretro.play
- libretro.scummvm
- libretro.citra
- parallel-launcher
- libretro.melondsds

---
### `aarch64-linux`

  ✅ 6 packages built:

- libretro.scummvm
- libretro.parallel-n64
- libretro.melondsds
- libretro.mupen64plus
- libretro.citra
- libretro.play

---
### `aarch64-darwin`

  ✅ 6 packages built:

- libretro.citra
- libretro.parallel-n64
- libretro.play
- libretro.scummvm
- libretro.mupen64plus
- libretro.melondsds
