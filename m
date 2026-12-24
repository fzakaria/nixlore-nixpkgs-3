From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackfire: 2026.12.1 -> 2026.12.2
Date: Thu, 24 Dec 2026 11:39:05 +0000
Message-ID: <606866.patch.d88fb800b756@nixpkgs.nixlore.dev>
In-Reply-To: <606866@nixpkgs.nixlore.dev>
References: <606866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606866/commits/d88fb800b7564fa1e26f0727c55b7d0ecf17231d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224113905.878iwwiPV1WaxemfeNsFyFr12cFUPnNw7Ep9K59GVws@z>

---
 pkgs/by-name/bl/blackfire/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/package.nix b/pkgs/by-name/bl/blackfire/package.nix
index 945c67210a7b..8c228a0bf9b6 100644
--- a/pkgs/by-name/bl/blackfire/package.nix
+++ b/pkgs/by-name/bl/blackfire/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "blackfire";
-  version = "2026.12.1";
+  version = "2026.12.2";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -60,19 +60,19 @@ stdenv.mkDerivation rec {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_amd64.deb";
-        hash = "sha256-aIfLbkqHfWsuJJ9lPa6GlVsd94hX5USGIwcuM1PPBcM=";
+        hash = "sha256-t9oXcHYApeZ1fIdJ75QunzlrHsaz1VBAr41GmnPT8bA=";
       };
       "i686-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_i386.deb";
-        hash = "sha256-2z2eXDabhho2gCh3jEOxH9WNQ0PQluoZ3bnHI8FY+5s=";
+        hash = "sha256-d1osYbL3Vep0XX+mN7rwMRfRYdvNfmVm4lLtLfMYlos=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_arm64.deb";
-        hash = "sha256-Gkpe0ZDBATYwItzFsyLqmVLFTWjdOM63Ia/Gc/DTAlA=";
+        hash = "sha256-k1YyxX25YRSojKBCpz3hqpoH4JsmhcdDwde4YGAKyt4=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://packages.blackfire.io/blackfire/${version}/blackfire-darwin_arm64.pkg.tar.gz";
-        hash = "sha256-co5IxGc5KiDzDhG2nPd1NzCEXb0r3//zuwc8ZIXWTV0=";
+        hash = "sha256-V3Kix50/hKqkUGNdi8BkV7KbWKRuxnwLPvvdUKQPrLw=";
       };
     };
 
