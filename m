From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udev service: restart on rules change
Date: Wed, 03 Feb 2016 12:48:13 +0000
Message-ID: <12797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12797
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more sledgehammer'y than `udevadm control -R` but I see no other easy way to do this on switch if `services.udev.packages` are changed. cc @edolstra for a potential advice on this.

Fixes #12790, should also benefit #12724. cc @ctheune for testing!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12797
base-commit: 1d70e2fb7533ffa87120323257f9c6ea0c4c8c9c
