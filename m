From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper: 779 -> 790
Date: Fri, 25 Dec 2026 09:14:30 +0000
Message-ID: <607156.patch.72c2f5c013fa@nixpkgs.nixlore.dev>
In-Reply-To: <607156@nixpkgs.nixlore.dev>
References: <607156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607156/commits/72c2f5c013fac5b7772810110376bacd3b166ce2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 18392c97a436..16d107e44302 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -12,7 +12,7 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "779";
+  version = "790";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-ogSIs+QDVVuRec5lrYivwOrdWUFEYO24EIM2k2s19sM=";
+    hash = "sha256-Ow1PAANXCty1EtcFIRcoGAJXCcx0OmU60Vj3kyeTkzY=";
   };
 
   nativeBuildInputs = [
