From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkLibretroCore: disable the retroarch launcher on darwin
Date: Sun, 27 Dec 2026 15:43:02 +0000
Message-ID: <608085.c8124101933@nixpkgs.nixlore.dev>
In-Reply-To: <608085@nixpkgs.nixlore.dev>
References: <608085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608085#issuecomment-8124101933
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Limited to a few packages, not a full review.

Commit: `a97e05f3b9efa2aad6a845180e8e3812b7c9b8da`

---
### `x86_64-linux`
Command: `nixpkgs-review pr 608085 --package retroarch --package parallel-launcher`

  ✅ 2 packages built:

- parallel-launcher
- retroarch

---
### `aarch64-linux`
Command: `nixpkgs-review pr 608085 --package retroarch`

  ✅ 1 package built:

- retroarch

---
### `aarch64-darwin`
Command: `nixpkgs-review pr 608085 --package libretro.gambatte --package libretro.fceumm --package libretro.vecx`

  ✅ 3 packages built:

- libretro.fceumm
- libretro.gambatte
- libretro.vecx
