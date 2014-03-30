From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix disnix related sources that were referencing dead hydra tarball
Date: Sun, 30 Mar 2014 19:45:19 +0000
Message-ID: <2078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2078
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disnix & Dysnomia reference sources from a hydra build that do not exist any more. This patch updates to more recent tarball builds. 

Also adds `getopt` dependency which appears to now be required.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2078
base-commit: 0469f92fafbaad45d5aebc4b2bea64bc59ce2ce8
