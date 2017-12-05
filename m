From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeorion: 0.4.6 -> 0.4.7
Date: Tue, 05 Dec 2017 19:13:25 +0000
Message-ID: <32357.patch.d1ad99782dfd@nixpkgs.nixlore.dev>
In-Reply-To: <32357@nixpkgs.nixlore.dev>
References: <32357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32357/commits/d1ad99782dfdc07a1b2302a9c9b9482c2b0d3caa
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeorion/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/freeorion/default.nix b/pkgs/games/freeorion/default.nix
index 438b01fe51ac..1ed8511bd004 100644
--- a/pkgs/games/freeorion/default.nix
+++ b/pkgs/games/freeorion/default.nix
@@ -2,12 +2,12 @@
 , libxslt, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  version = "0.4.6";
+  version = "0.4.7.1_2017-09-03";
   name = "freeorion-${version}";
 
   src = fetchurl {
-    url = "https://github.com/freeorion/freeorion/releases/download/v0.4.6/FreeOrion_v0.4.6_2016-09-16.49f9123_Source.tar.gz";
-    sha256 = "04g3x1cymf7mnmc2f5mm3c2r5izjmy7z3pvk2ykzz8f8b2kz6gry";
+    url = "https://github.com/freeorion/freeorion/releases/download/v0.4.7.1/FreeOrion_v0.4.7.1_2017-09-03.139ffd9_Source.tar.gz";
+    sha256 = "0cd11yd93x4mybxhl0mwxpc3a65d8n8l6n53jldk4ilf64iy3b0m";
   };
 
   buildInputs = [ cmake boost SDL2 python2 freetype openal libogg libvorbis zlib libpng libtiff libjpeg mesa glew doxygen makeWrapper ];
