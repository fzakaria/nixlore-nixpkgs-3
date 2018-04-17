From: "Gol D. Roger" <rogergthepirateking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mercurial: 4.5.2 -> 4.5.3
Date: Tue, 17 Apr 2018 17:12:27 +0000
Message-ID: <39081.patch.5555ecea46de@nixpkgs.nixlore.dev>
In-Reply-To: <39081@nixpkgs.nixlore.dev>
References: <39081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39081/commits/5555ecea46de46098f9d6f624263f7380cb4c480
X-GitHub-Login: KingOfThePirates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mercurial/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index a00393abf270..2e447e00f1d4 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -4,7 +4,7 @@
 
 let
   # if you bump version, update pkgs.tortoisehg too or ping maintainer
-  version = "4.5.2";
+  version = "4.5.3";
   name = "mercurial-${version}";
   inherit (python2Packages) docutils hg-git dulwich python;
 in python2Packages.buildPythonApplication {
@@ -13,7 +13,7 @@ in python2Packages.buildPythonApplication {
 
   src = fetchurl {
     url = "https://mercurial-scm.org/release/${name}.tar.gz";
-    sha256 = "14732hhw2ibvy5khqxjc8a983z3rib5vp9lqfbws80lm3kyryjm4";
+    sha256 = "1z08g33nz2zza3zrix80hd7bpxrnc5d2ik4klsmyjn8yxxbv4k4w";
   };
 
   inherit python; # pass it so that the same version can be used in hg2git
