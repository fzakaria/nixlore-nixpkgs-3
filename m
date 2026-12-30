From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.photutils: 3.1.1 -> 3.2.0
Date: Wed, 30 Dec 2026 11:27:12 +0000
Message-ID: <609397.patch.9dabf9d628ba@nixpkgs.nixlore.dev>
In-Reply-To: <609397@nixpkgs.nixlore.dev>
References: <609397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609397/commits/9dabf9d628ba695291c513f68861754189e978f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/photutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index c845122a3ceb..49c45325097c 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "photutils";
-  version = "3.1.1";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "photutils";
     tag = finalAttrs.version;
-    hash = "sha256-+du91hxC9/bI2Qkgw9G+dwxl5orBX109H01mvm2fQ/s=";
+    hash = "sha256-M6qyiJrhbdmZ32f744xDypcHJTKQFNj7ERrvndlY1NM=";
   };
 
   build-system = [
