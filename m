From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php53: fix build on darwin
Date: Sun, 14 Jul 2013 01:51:13 +0000
Message-ID: <748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/748
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add empty unix.h header
- build with kerberos
- ensure the binary has no extension

There were some strange things happening on another darwin system I have. These fixes mean the build will work on more versions of OS X.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/748
base-commit: b084b29d268d534464862860f81426274581c2e6
