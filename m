From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] evolution: 3.62.0 -> 3.62.2
Date: Thu, 10 Dec 2026 21:53:25 +0000
Message-ID: <600515.patch.7da1a2b7697a@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/7da1a2b7697a00b9e380f26e4e2336414bd6c03d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215325.fMINVAd4dVRyhr60RXByV1IbO4mBCI6XGpUGHSxmNUo@z>

https://gitlab.gnome.org/GNOME/evolution/-/compare/3.62.0...3.62.2
---
 pkgs/by-name/ev/evolution/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evolution/package.nix b/pkgs/by-name/ev/evolution/package.nix
index dc044755a25b..5d236ff352da 100644
--- a/pkgs/by-name/ev/evolution/package.nix
+++ b/pkgs/by-name/ev/evolution/package.nix
@@ -49,7 +49,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evolution";
-  version = "3.62.0";
+  version = "3.62.2";
 
   outputs = [
     "out"
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution/${lib.versions.majorMinor finalAttrs.version}/evolution-${finalAttrs.version}.tar.xz";
-    hash = "sha256-f8LMQOFpm/cGtc/PAlVlD8RiO5ntvHLFrQJs6iWHo9Y=";
+    hash = "sha256-eUDz5GVXTmXOjjI1op1TwOVJNB4WpqghdPJV4z0Yz6c=";
   };
 
   nativeBuildInputs = [
