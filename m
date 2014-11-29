From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccl: fix paths to coreutils
Date: Sat, 29 Nov 2014 06:20:30 +0000
Message-ID: <5174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefile used references to /bin/rm, which breaks build on pure systems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5174
base-commit: 88d4ae98ae6f8043572a2afc0b21f33bbaab532c
