From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Tue, 14 Jul 2015 20:48:34 +0000
Message-ID: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrades popcorntime from 0.3.7.2 to 0.3.8-0. 0.3.8 was packaged differently, which required to build the package from source. It also needed nwjs 0.12, which is also added in this PR.

Many thanks to @MasseGuillaume who did the initial work for the upgrade. This should solve issue #8800.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8819
base-commit: 255a123a0e611a74b6a98f33974c6423bca65052
