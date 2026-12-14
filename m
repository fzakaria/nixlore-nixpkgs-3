From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackfire: 2026.11.1 -> 2026.12.1
Date: Mon, 14 Dec 2026 14:21:30 +0000
Message-ID: <602339.patch.95c1879bafeb@nixpkgs.nixlore.dev>
In-Reply-To: <602339@nixpkgs.nixlore.dev>
References: <602339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602339/commits/95c1879bafeb94b69159837d1db9bb12b124b76d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c89bacca2d714d33a25e5883b7a78980ac9784d7)
---
 pkgs/by-name/bl/blackfire/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/package.nix b/pkgs/by-name/bl/blackfire/package.nix
index 84b370160b06..945c67210a7b 100644
--- a/pkgs/by-name/bl/blackfire/package.nix
+++ b/pkgs/by-name/bl/blackfire/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "blackfire";
-  version = "2026.11.1";
+  version = "2026.12.1";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -60,19 +60,19 @@ stdenv.mkDerivation rec {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_amd64.deb";
-        hash = "sha256-3D4pIQjDAg4gY/bwJ1+w1vTxAGbYFCy8Qp6Ek+OvBjM=";
+        hash = "sha256-aIfLbkqHfWsuJJ9lPa6GlVsd94hX5USGIwcuM1PPBcM=";
       };
       "i686-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_i386.deb";
-        hash = "sha256-FNpnxSA8UpsxJaPJPGvxD5Oglwt7WPOJJBiAeC73Cug=";
+        hash = "sha256-2z2eXDabhho2gCh3jEOxH9WNQ0PQluoZ3bnHI8FY+5s=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_arm64.deb";
-        hash = "sha256-0kaqXFY+qr2NoFp94txshpw51OTFi+BkcV1MGhxiDbE=";
+        hash = "sha256-Gkpe0ZDBATYwItzFsyLqmVLFTWjdOM63Ia/Gc/DTAlA=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://packages.blackfire.io/blackfire/${version}/blackfire-darwin_arm64.pkg.tar.gz";
-        hash = "sha256-c1gnYAI+ToUObeCsOCEV+1scnBc30FN65YDOxA8y3bk=";
+        hash = "sha256-co5IxGc5KiDzDhG2nPd1NzCEXb0r3//zuwc8ZIXWTV0=";
       };
     };
 
