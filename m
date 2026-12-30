From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-gop: 2.2.1 -> 2.2.2
Date: Wed, 30 Dec 2026 23:33:41 +0000
Message-ID: <609615.patch.0d7c6359fa9a@nixpkgs.nixlore.dev>
In-Reply-To: <609615@nixpkgs.nixlore.dev>
References: <609615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609615/commits/0d7c6359fa9a931839f44ca92c46ca984743fa39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-gop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-gop/package.nix b/pkgs/by-name/du/dux-gop/package.nix
index 608bee3386bb..241cc13eaad5 100644
--- a/pkgs/by-name/du/dux-gop/package.nix
+++ b/pkgs/by-name/du/dux-gop/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-gop";
-  version = "2.2.1";
+  version = "2.2.2";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-gop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pwh1Fcah3Gq1psM6cVHwZWsX65VoIcjVRHQc22TchDY=";
+    hash = "sha256-ETR41MXZa5Mry+OfVeHteuptHdL6j7ree45133/WHRA=";
   };
 
   vendorHash = "sha256-ajtmBCQ4OdIpjOQeiL+hj3e6PL2Np4NLnMAcA1AsW/w=";
