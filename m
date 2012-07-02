From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Extend compiler wrapper scripts to allow compilation of "/dev/null" input.
Date: Mon, 02 Jul 2012 15:06:20 +0000
Message-ID: <31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature sounds crazy, but it is used in some configure scripts (e.g. xbmc).
This patch causes an almost complete rebuild of Nixpkgs.

Patch submitted by Jan Malakhovski oxij@oxij.org.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31
base-commit: f9d9a0c4ca6a0ac2630d49a1dd4f1cc4ac3131e7
