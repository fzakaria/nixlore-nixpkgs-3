From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: 8u60 -> 8u65, 8u66
Date: Wed, 21 Oct 2015 12:24:19 +0000
Message-ID: <10510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10510
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8u65 is a Critical Patch Update (CPU), contains critical security updates.
8u66 is a Patch Set Update (PSU), contains all updates of the CPU, plus additional fixes.

Oracle recommends using CPU version unless users are affected by the bugs fixed by the PSU, so that I made separate packages for each versions and made CPU version as the defaults (without postfix).
http://www.oracle.com/technetwork/java/javase/cpu-psu-explained-2331472.html

8u65 release notes: http://www.oracle.com/technetwork/java/javase/8u65-relnotes-2687063.html
8u66 release notes: http://www.oracle.com/technetwork/java/javase/8u66-relnotes-2692847.html

Both tested on x86_64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10510
base-commit: 5cbc177dfbab2b9348e7485d3ceaf0ed5ac4a5bf
