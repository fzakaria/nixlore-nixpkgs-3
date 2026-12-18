From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] at-spi2-core: 2.60.7 -> 2.60.8
Date: Fri, 18 Dec 2026 15:57:11 +0000
Message-ID: <604266.patch.d560031ea8f0@nixpkgs.nixlore.dev>
In-Reply-To: <604266@nixpkgs.nixlore.dev>
References: <604266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604266/commits/d560031ea8f01d83efc0784d9b804e2533397bf6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/at-spi2-core/-/compare/2.60.7...2.60.8

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51.
---
 pkgs/by-name/at/at-spi2-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 2aaac993d15a..d4253ea93807 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "at-spi2-core";
-  version = "2.60.7";
+  version = "2.60.8";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/at-spi2-core/${lib.versions.majorMinor finalAttrs.version}/at-spi2-core-${finalAttrs.version}.tar.xz";
-    hash = "sha256-kok8gYg1UmS6Y5yj0nlDQ3sm7waZceqfqksg3kBZW5o=";
+    hash = "sha256-c0/xXsoxjN6sYwMVuS8Eps+br2Du4un+dxrpeVRvduU=";
   };
 
   nativeBuildInputs = [
