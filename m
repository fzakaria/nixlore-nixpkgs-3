From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Fri, 12 Oct 2018 20:12:21 +0000
Message-ID: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets rid of:
-  avrbinutils
-  avrgcc

to replace with:
-  pkgsCross.avr.buildPackages.binutils
-  pkgsCross.avr.buildPackages.gcc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48286
base-commit: 032a2b3907fe3db59d7d7839c395a01140d1a478
