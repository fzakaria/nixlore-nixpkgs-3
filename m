From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix & update hugin and enblend-enfuse
Date: Sat, 12 Jul 2014 11:21:39 +0000
Message-ID: <3251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3251
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patchset updates hugin (panorama creation tool) and enblend-enfuse (commandline image merging/blending tool) to their latest versions.
Enblends current version on master won't build cause the needed patches don't exist anymore and therefor draws hugin and enblend to be broken. However these patches aren't needed in the latest version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3251
base-commit: 01a32db864a16265ac2239116e5a5f0080a98e99
