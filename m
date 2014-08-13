From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable parallel building for GCC.
Date: Wed, 13 Aug 2014 19:54:24 +0000
Message-ID: <3571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3571
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if using profiledbootstrap.  This was unsafe before 4.8, and
then the documentation was not fixed on time.

The documentation got fixed here:
  https://github.com/gcc-mirror/gcc/commit/c763997f340ec1fab37ad538b57afdad4f4bf747

But the actual code was already fixed here:
  https://github.com/gcc-mirror/gcc/commit/5d2fca09d543d4b42b99fe20f412efb78cc50ec3

So this is safe both for GCC 4.8 and GCC 4.9.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3571
base-commit: 6c2763c3bf2ca6be4c71fd12ec99925599352591
