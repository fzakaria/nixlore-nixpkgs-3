From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evopedia: remove package
Date: Thu, 25 Apr 2019 08:18:19 +0000
Message-ID: <60199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60199
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The last upstream update was in 2014. While the software might still work, its usefulness depends on data archives, which are not updated anymore and have not been for several years.

Upstream suggests to use kiwix instead.

I used to use this back in the day and ran one of the nodes for generating the archives, so I got notified about the discontinuation, by the author. When I spotted it in #33248, I thought it should probably be dropped.

---

cc maintainer: @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60199
base-commit: dfd8f84aef129f1978e446b5d45ef05cd4421821
