From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc10, gfortran10, gnat10: init at 10.1.0
Date: Fri, 08 May 2020 06:15:44 +0000
Message-ID: <87237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is copied as-is from 9 (except version and hash).
Some platform-specific patches might not apply anymore;
I'm lazily leaving that for the community to fix.

###### Motivation for this change

https://gcc.gnu.org/pipermail/gcc-announce/2020/000163.html

###### Things done

Compiled some packages with gcc10Stdenv on {x86_64,aarch64}-linux.  More checks in progress ATM.

_Also, `meta.maintainers` member requested for review._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87237
base-commit: d78ba41a5604c8e06d40756a2436e52169354d36
