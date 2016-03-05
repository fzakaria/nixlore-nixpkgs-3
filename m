From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exim: 4.86 -> 4.86.2
Date: Sat, 05 Mar 2016 10:44:42 +0000
Message-ID: <13687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13687
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the patch against 40c586b7ce2c559374df435f46d673baf711c543 (nixos-unstable) and it's currently running on all my machines, receiving and sending mail.

This patch fixes [CVE-2016-1531](http://www.exim.org/static/doc/CVE-2016-1531.txt).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13687
base-commit: 676019bd85ecc53a8ea614d329c0aa9a46f8e1bc
