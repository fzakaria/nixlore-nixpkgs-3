From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.{dolphin,mame2015,mame2016}: fix build on darwin
Date: Mon, 28 Dec 2026 04:14:45 +0000
Message-ID: <608344.c8138823597@nixpkgs.nixlore.dev>
In-Reply-To: <608344@nixpkgs.nixlore.dev>
References: <608344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608344#issuecomment-8138823597
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Limited to the 3 changed cores, `retroarch-free` and `retroarch-full` not built.

Command: `nixpkgs-review pr 608344 --extra-nixpkgs-config '{ allowUnfree = true; }' --package libretro.dolphin --package libretro.mame2015 --package libretro.mame2016`
Commit: `c6f8df3cfc60d889209dd0ba28a1e7cb13fc3ff6`

---
### `x86_64-linux`

  ✅ 3 packages built:

- libretro.mame2016
- libretro.mame2015
- libretro.dolphin

---
### `aarch64-linux`

  ✅ 3 packages built:

- libretro.mame2015
- libretro.mame2016
- libretro.dolphin

---
### `aarch64-darwin`

  ✅ 3 packages built:

- libretro.mame2015
- libretro.dolphin
- libretro.mame2016
