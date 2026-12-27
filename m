From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libretro: fix build of 9 more cores on darwin
Date: Sun, 27 Dec 2026 23:47:31 +0000
Message-ID: <608274.c8133540354@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274#issuecomment-8133540354
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Limited to the 9 changed cores, `retroarch-free` and `retroarch-full` not built.

Command: `nixpkgs-review pr 608274 --extra-nixpkgs-config '{ allowUnfree = true; }' --package libretro.bluemsx --package libretro.dosbox-pure --package libretro.mame2003 --package libretro.mame2003-plus --package libretro.beetle-supafaust --package libretro.bsnes-hd --package libretro.eightyone --package libretro.hatari --package libretro.thepowdertoy`
Commit: `ad90d1808910ffc7f3ccf89825f1080f300e7827`

---
### `x86_64-linux`

  ✅ 9 packages built:

- libretro.beetle-supafaust
- libretro.bsnes-hd
- libretro.mame2003-plus
- libretro.mame2003
- libretro.bluemsx
- libretro.hatari
- libretro.thepowdertoy
- libretro.eightyone
- libretro.dosbox-pure

---
### `aarch64-linux`

  ✅ 9 packages built:

- libretro.hatari
- libretro.beetle-supafaust
- libretro.bsnes-hd
- libretro.dosbox-pure
- libretro.eightyone
- libretro.mame2003
- libretro.bluemsx
- libretro.thepowdertoy
- libretro.mame2003-plus

---
### `aarch64-darwin`

  ✅ 9 packages built:

- libretro.beetle-supafaust
- libretro.dosbox-pure
- libretro.eightyone
- libretro.bluemsx
- libretro.mame2003
- libretro.mame2003-plus
- libretro.hatari
- libretro.thepowdertoy
- libretro.bsnes-hd
