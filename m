From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] r-modules: mark mzR broken
Date: Wed, 23 Mar 2016 06:12:03 +0000
Message-ID: <14144.patch.2f6581df0010@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144/commits/2f6581df0010a014ae5c10330aab725f82ecd36e
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d339eaccf750..a64d3bdf09c7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -696,6 +696,18 @@ let
 
   # Packages which cannot be installed due to lack of dependencies or other reasons.
   brokenPackages = [
+    "Risa" # depends on broken package mzR
+    "Metab" # depends on broken package mzR
+    "faahKO" # depends on broken package mzR
+    "cosmiq" # depends on broken package mzR
+    "metaMS" # depends on broken package mzR
+    "flagme" # depends on broken package mzR
+    "CAMERA" # depends on broken package mzR
+    "xcms" # depends on broken package mzR
+    "SIMAT" # depends on broken package mzR
+    "RMassBank" # depends on broken package mzR
+    "MSeasy" # depends on broken package mzR
+    "mzR" # broken build
     "spoccutils" # depends on broken package spocc
     "mapr" # depends on broken package spocc
     "vmsbase" # broken build
