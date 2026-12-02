From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscadPackages.bosl2: 2.0.787 -> 2.0.794
Date: Wed, 02 Dec 2026 11:08:21 +0000
Message-ID: <596556.patch.de15b2db0657@nixpkgs.nixlore.dev>
In-Reply-To: <596556@nixpkgs.nixlore.dev>
References: <596556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596556/commits/de15b2db0657a7b6baf0774d7d3144bbe67a9efe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/openscad-packages/bosl2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/openscad-packages/bosl2/default.nix b/pkgs/development/openscad-packages/bosl2/default.nix
index 8f46b4897af5..a50f29dc7030 100644
--- a/pkgs/development/openscad-packages/bosl2/default.nix
+++ b/pkgs/development/openscad-packages/bosl2/default.nix
@@ -9,7 +9,7 @@
 
 buildOpenSCADPackage (finalAttrs: {
   pname = "bosl2";
-  version = "2.0.787";
+  version = "2.0.794";
   libName = "BOSL2";
 
   installTargets = [ "*.scad" ];
@@ -18,7 +18,7 @@ buildOpenSCADPackage (finalAttrs: {
     owner = "BelfrySCAD";
     repo = "BOSL2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-urKvBxfpPmIOL2dNdqYdWyvE8dVQurEqzx1W/6Axjkg=";
+    hash = "sha256-6p/omGM5Zj1OAVNsorK5H+ondk+J8XFh+ySvYw5wzOs=";
   };
 
   passthru = {
