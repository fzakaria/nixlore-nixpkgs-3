From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pagmo2, pythonPackages.pygmo fixes
Date: Thu, 13 Dec 2018 20:08:37 +0000
Message-ID: <51959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51959
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #51399 with @dotlambda [change](https://github.com/dotlambda/nixpkgs/commit/4d0a5619cd8e54e4572c1a6d26b636bacd139d46) which looked fine.

This change was meant to fix issues with https://github.com/NixOS/nixpkgs/pull/50645 so I've brought it here as well for testing.

###### Things done

I've checked that at least that the packages in question would build.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51959
base-commit: 0adf200ad593273543c7be9ea9391bea56501ad9
