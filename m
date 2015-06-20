From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steam: add xrandr binary to env
Date: Sat, 20 Jun 2015 01:56:41 +0000
Message-ID: <8426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8426
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Games utilizing LWJGL >= 2.4 && < 3.0 need this as the framework parses
display information from the command line output of xrandr[1](https://github.com/LWJGL/lwjgl/blob/46f602f0c680a92349b4185f886609200d614990/src/java/org/lwjgl/opengl/XRandR.java#L72) on Linux.
There are a number of LWJGL games on Steam currently.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8426
base-commit: a00d5998dad4aa2c86fb2caeccebe0fc248c391d
