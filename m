From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro: fix build of 20 cores on darwin
Date: Sun, 27 Dec 2026 23:06:39 +0000
Message-ID: <608251.c8132769915@nixpkgs.nixlore.dev>
In-Reply-To: <608251@nixpkgs.nixlore.dev>
References: <608251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608251#issuecomment-8132769915
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Limited to the 20 changed cores, `retroarch-free` and `retroarch-full` not built.

Command: `nixpkgs-review pr 608251 --package libretro.stella --package libretro.mgba --package libretro.bsnes --package libretro.desmume --package libretro.desmume2015 --package libretro.atari800 --package libretro.beetle-pce --package libretro.beetle-pce-fast --package libretro.fuse --package libretro.yabause --package libretro.vice-x64 --package libretro.vice-x128 --package libretro.vice-x64dtv --package libretro.vice-x64sc --package libretro.vice-xcbm2 --package libretro.vice-xcbm5x0 --package libretro.vice-xpet --package libretro.vice-xplus4 --package libretro.vice-xscpu64 --package libretro.vice-xvic`
Commit: `67d49bfc5af86902ac7bfbe84d61da3c29243c87`

---
### `x86_64-linux`

  ✅ 20 packages built:

- libretro.desmume2015
- libretro.bsnes
- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-x64
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.yabause
- libretro.vice-xvic
- libretro.beetle-pce-fast
- libretro.fuse
- libretro.vice-x128
- libretro.stella
- libretro.mgba
- libretro.beetle-pce
- libretro.atari800
- libretro.desmume

---
### `aarch64-linux`

  ✅ 20 packages built:

- libretro.atari800
- libretro.beetle-pce
- libretro.bsnes
- libretro.beetle-pce-fast
- libretro.vice-xcbm5x0
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.fuse
- libretro.vice-x64dtv
- libretro.mgba
- libretro.vice-xcbm2
- libretro.desmume
- libretro.vice-x64
- libretro.vice-x128
- libretro.stella
- libretro.vice-xpet
- libretro.desmume2015
- libretro.yabause
- libretro.vice-xvic
- libretro.vice-x64sc

---
### `aarch64-darwin`

  ✅ 20 packages built:

- libretro.atari800
- libretro.bsnes
- libretro.beetle-pce
- libretro.beetle-pce-fast
- libretro.fuse
- libretro.desmume
- libretro.stella
- libretro.vice-x128
- libretro.vice-x64
- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.yabause
- libretro.desmume2015
- libretro.mgba
