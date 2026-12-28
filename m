From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.{beetle-saturn,blastem,flycast,puae2021}: enable on darwin
Date: Mon, 28 Dec 2026 03:56:22 +0000
Message-ID: <608338.c8138462875@nixpkgs.nixlore.dev>
In-Reply-To: <608338@nixpkgs.nixlore.dev>
References: <608338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608338#issuecomment-8138462875
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Limited to the 4 changed cores, `retroarch-free` and `retroarch-full` not built.

Command: `nixpkgs-review pr 608338 --extra-nixpkgs-config '{ allowUnfree = true; }' --package libretro.beetle-saturn --package libretro.blastem --package libretro.flycast --package libretro.puae2021`
Commit: `a724d913f7ba21adbc9048068685be642d1a2d76`

---
### `x86_64-linux`

  ✅ 4 packages built:

- libretro.beetle-saturn
- libretro.flycast
- libretro.puae2021
- libretro.blastem

---
### `aarch64-linux`

  ✅ 4 packages built:

- libretro.beetle-saturn
- libretro.flycast
- libretro.blastem
- libretro.puae2021

---
### `aarch64-darwin`

  ✅ 4 packages built:

- libretro.beetle-saturn
- libretro.puae2021
- libretro.blastem
- libretro.flycast
