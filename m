From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-packages numba: init at 0.21.0
Date: Sat, 29 Aug 2015 09:46:00 +0000
Message-ID: <9516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt at packaging numba, a Python JIT using LLVM.
Unfortunately llvmlite, the bindings, seem to segfault.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9516
base-commit: 7802f5c79394d0fd347059c23b4528f4679ea076
