From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thin-provisioning-tools: 1.3.4 -> 1.3.5
Date: Wed, 23 Dec 2026 08:42:12 +0000
Message-ID: <606319.patch.123072c6232c@nixpkgs.nixlore.dev>
In-Reply-To: <606319@nixpkgs.nixlore.dev>
References: <606319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606319/commits/123072c6232c1f5b149639517e00374187aa58db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thin-provisioning-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thin-provisioning-tools/package.nix b/pkgs/by-name/th/thin-provisioning-tools/package.nix
index 6d6fb0edc2c6..06915b2f71f3 100644
--- a/pkgs/by-name/th/thin-provisioning-tools/package.nix
+++ b/pkgs/by-name/th/thin-provisioning-tools/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "thin-provisioning-tools";
-  version = "1.3.4";
+  version = "1.3.5";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jthornber";
     repo = "thin-provisioning-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eSiPm444SnV4gGRmB084RYettGw4meKRElebMuE+IFo=";
+    hash = "sha256-t6zA8/+PqRdyVtC1CWLeNJUt967a6PfiqQd8jO2WJ/w=";
   };
 
   depsBuildBuild = [
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
-  cargoHash = "sha256-2Nv9CxtXbG4QoxXgdKmPTFz0H+5kkWhYFw6+yr8RMLY=";
+  cargoHash = "sha256-YMsRoLrV46voqmH16kxE6LPkoRL5o+0fbcXioAvx55s=";
 
   passthru.tests = {
     inherit (nixosTests.lvm2) lvm-thinpool-linux-latest;
