From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yardstick: 0.17.0 -> 0.17.1
Date: Mon, 28 Dec 2026 01:45:17 +0000
Message-ID: <608294.patch.db8c5ca9b1c8@nixpkgs.nixlore.dev>
In-Reply-To: <608294@nixpkgs.nixlore.dev>
References: <608294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608294/commits/db8c5ca9b1c806254132a0e7405f1bb6662db4c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yardstick/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yardstick/package.nix b/pkgs/by-name/ya/yardstick/package.nix
index 0856e5538f28..6b70ce6abd22 100644
--- a/pkgs/by-name/ya/yardstick/package.nix
+++ b/pkgs/by-name/ya/yardstick/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "yardstick";
-  version = "0.17.0";
+  version = "0.17.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "anchore";
     repo = "yardstick";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7YCR1cVW9YRjA4BSkCRiIZb/iy2upi+BhHG7EwnrrG8=";
+    hash = "sha256-HssQ2MSd/0L+yHm2cu7t6R713Hxm74kFXiC4LuxdRcI=";
   };
 
-  vendorHash = "sha256-y0U/H6Grk2s2+Sb/5lRTgv8a2Ttnqo2eEKISB+eF4K0=";
+  vendorHash = "sha256-vIEI44chcWvAHsH6qzwQs/xn4TbnMMTHjkOTFqp1Wqs=";
 
   subPackages = [ "cmd/yardstick" ];
 
