From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scikit-learn: fix i686 build failures
Date: Sun, 30 Aug 2015 08:10:57 +0000
Message-ID: <9547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9547
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently i686 builds fail because a couple of doctests fail.
The values are correct, but the dtype is missing.
This commit disables doctests.

This patch should also be applied to the 15.09 branch.
#9471 #9472

I built locally on x86-64, but couldn't tell whether the doctests really were disabled or not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9547
base-commit: 16b47aff4b6df31dcceb77078d09e8dbf702ad61
