From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdb: add multitarget option
Date: Thu, 18 Feb 2016 05:36:38 +0000
Message-ID: <13087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13087
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multitarget option builds gdb with support for all targets. That's
similar to gdb-multiarch package in Ubuntu or gdb with multitarget
USE-flag in Gentoo.

Tested on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13087
base-commit: de5a233a71213101ccb3e06bad6a33d088f9e7f9
