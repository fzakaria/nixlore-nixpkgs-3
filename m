From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocenaudio: 3.22.3 -> 3.22.4
Date: Sat, 19 Dec 2026 09:57:50 +0000
Message-ID: <604589.patch.603c9b7f85b3@nixpkgs.nixlore.dev>
In-Reply-To: <604589@nixpkgs.nixlore.dev>
References: <604589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604589/commits/603c9b7f85b33f18a35d8ea554f3553286f968a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index 4bda4ece85a6..cfa0a3c083f5 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.22.3";
+  version = "3.22.4";
 
   src = fetchurl {
     name = "ocenaudio.deb";
     url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
-    hash = "sha256-ZG8g5Me4PCCjpdKD5JdtWfCdaRmC92HVo43TCMSmquQ=";
+    hash = "sha256-NRDUehDGayQwpB6vH5Lj+bWxnR1EJmBta5PC7kE06XU=";
   };
 
   autoPatchelfIgnoreMissingDeps = [
