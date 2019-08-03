From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 03 Aug 2019 04:58:24 +0000
Message-ID: <65360.c517894603@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-517894603
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last changes, I have included some of the changes from https://github.com/S-NA/nixpkgs/commit/ff110076f943719868b68e76415a1c63dc07db47, though I also verified almost every assumptions about the build system. Things that were removed were simply not present in the source of netsurf, or not required for gtk and framebuffer to work.

The next steps, which I think should be handled in a new PR, is to rework the "public-facing" bits, the bits under the `netsurf` attrset.
