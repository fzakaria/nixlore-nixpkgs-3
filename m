From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] luit: fix build on stdenv-updates branch with --disable-selective-werror
Date: Wed, 10 Jul 2013 04:38:04 +0000
Message-ID: <734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/734
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling luit failed with "implicit declaration of function 'posix_openpt'".  Following suggestion at https://bugs.freedesktop.org/show_bug.cgi?id=47792 to fix it.

I am providing this patch to you under an open source license. Because I have done this work with my own personal resources, the license you receive to my code is from me and not from my employer (Facebook).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/734
base-commit: dc8d794208ddca5c544e9102126c5ab93e93b6ea
