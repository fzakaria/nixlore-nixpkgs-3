From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: bump to 8u25, 7u71, and 7u72
Date: Wed, 15 Oct 2014 10:38:34 +0000
Message-ID: <4541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4541
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From this version, Oracle provides two versions of JDK 7.
- JDK 7u71 is a Critical Patch Update (CPU) containing security and critical bug fixes.
- JDK 7u72 is a Patch Set Update (PSU) containing fixes of the CPU as well as non-critical fixes.

They says "Oracle strongly recommends that all Java SE users upgrade to the latest CPU release available for a release family. Most users should choose the CPU release." 
http://www.oracle.com/technetwork/java/javase/downloads/cpu-psu-explained-2331472.html

`oraclejdk7` is the CPU package. I added `oraclejdk7psu` for PSU version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4541
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
