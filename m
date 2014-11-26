From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ImageMagick 6.8.9-9 is gone
Date: Wed, 26 Nov 2014 11:05:12 +0000
Message-ID: <5133.patch.b87b73e6e358@nixpkgs.nixlore.dev>
In-Reply-To: <5133@nixpkgs.nixlore.dev>
References: <5133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5133/commits/b87b73e6e358e3e7e7f294ba3d10a6e7d15ad95c
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ImageMagick 6.8.9-9 cannot be found on mirrors.
---
 pkgs/applications/graphics/ImageMagick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index da2ca64d9758..cdc2fc17e535 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -20,7 +20,7 @@
 
 let
 
-  version = "6.8.9-8";
+  version = "6.9.0-0";
 
   arch =
     if stdenv.system == "i686-linux" then "i686"
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://imagemagick/${name}.tar.xz";
-    sha256 = "1c792hbwi308lm9xkml319xaa4w3bz6hwy6i92jwrm7kqr4h8di7";
+    sha256 = "1dmrl5x63msdnxsf4cmhz5v4ard2z3jrgp2zhqlb27399j81qcqj";
   };
 
   enableParallelBuilding = true;
