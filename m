From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: bump to 8u25, 7u71, and 7u72
Date: Tue, 28 Oct 2014 11:33:06 +0000
Message-ID: <4696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4696
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Oracle JDK 7 and 8.

From this version, Oracle provides two versions of JDK 7.
- JDK 7u71 is a Critical Patch Update (CPU) containing security and critical bug fixes.
- JDK 7u72 is a Patch Set Update (PSU) containing fixes of the CPU as well as non-critical fixes.

They says "Oracle strongly recommends that all Java SE users upgrade to the latest CPU release available for a release family. Most users should choose the CPU release."
http://www.oracle.com/technetwork/java/javase/downloads/cpu-psu-explained-2331472.html

oraclejdk7 is the CPU package. I added oraclejdk7psu for PSU version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4696
base-commit: 2900e00ba822da2faf1bc2a592e91f739a807514
