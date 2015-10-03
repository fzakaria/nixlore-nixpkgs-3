From: "atanasi" <atanasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] zbackup: init at 1.4.4, fetchhg: fixed nix-prefetch-hg interpreter, textadept: 8.0 -> 8.2, geany: add geany-with-vte to use the terminal
Date: Sat, 03 Oct 2015 10:34:00 +0000
Message-ID: <10199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10199
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64 Linux, seems to work.
The script nix-prefetch-hg used the == operator with test, which is not necessarily supported by /bin/sh.
cc @jagajaga @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10199
base-commit: 2adbe278d82363554d64b833d6b943024e9ae8b1
