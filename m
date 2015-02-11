From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failing test in coreutils
Date: Wed, 11 Feb 2015 16:38:18 +0000
Message-ID: <6306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6306
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test for dd/sparse.sh fails when building coreutils in 77f160e

---

building tests/dd/sparse.log
FAIL: tests/dd/sparse.sh

---

https://gist.github.com/vandenoever/816b177b0c4ba99c5477
I've tried finding the offending commit with git bisect, but this did not lead me to the offending commit.

I'm running NixOS 14.12 on btrfs with kernel 3.18.0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6306
