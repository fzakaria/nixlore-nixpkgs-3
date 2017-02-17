From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update grub to latest upstream release
Date: Fri, 17 Feb 2017 22:44:06 +0000
Message-ID: <22923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22923
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been some upstream activity recently, let's update to the
latest upstream tag. Yes, it's -rc1 but that should be an improvement
over a year-and-a-half olf random git commit.

I guess it could be worth to get this to 17.03? cc @edolstra @globin.

I have tested this on one machine with ext4 rootfs and no separate boot. Also the installer tests I've tried pass. Would be nice to have a bit more testing, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22923
base-commit: 0a22a8607a4bbfd76735ee314923b4336a752bf4
