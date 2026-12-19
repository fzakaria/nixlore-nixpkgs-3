From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocenaudio: 3.22.3 -> 3.22.6
Date: Sat, 19 Dec 2026 09:57:50 +0000
Message-ID: <604589.patch.82cb3525dfdb@nixpkgs.nixlore.dev>
In-Reply-To: <604589@nixpkgs.nixlore.dev>
References: <604589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604589/commits/82cb3525dfdb29536f38150913545fe8b16a0e21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index 4bda4ece85a6..1cea2aa99ce4 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.22.3";
+  version = "3.22.6";
 
   src = fetchurl {
     name = "ocenaudio.deb";
     url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
-    hash = "sha256-ZG8g5Me4PCCjpdKD5JdtWfCdaRmC92HVo43TCMSmquQ=";
+    hash = "sha256-WFwTbpQ4VuKQ7I0mk7AK+80hIxv/z3JeBVSSNGWRfeI=";
   };
 
   autoPatchelfIgnoreMissingDeps = [
