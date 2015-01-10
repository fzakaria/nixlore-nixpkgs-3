From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enlightenment: import dialog fix
Date: Sat, 10 Jan 2015 03:39:16 +0000
Message-ID: <5682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5682
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix import issue.

Ex.: you can import/use *.edj wallpapers and you can use system wallpapers in the wallpaper chooser window because they are already compiled, but with this fix you can now select _any_ wallpaper without error - the Enlightenment in Nixos can now compile pictures on its own... baby steps :D

Please do report more bugs for this desktop... my "E bug fixing warfare" TODO-list is kind of empty now.

Slowly I will catch them all!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5682
base-commit: 6e008f05ab38b0c14eb5cee6c4f4011b2ea81ffb
