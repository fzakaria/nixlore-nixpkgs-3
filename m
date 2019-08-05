From: "Chris Hodapp" <hodapp87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: 2018-07-01 -> 2019-08-05
Date: Mon, 05 Aug 2019 22:11:48 +0000
Message-ID: <66128.patch.7b470c1ccffa@nixpkgs.nixlore.dev>
In-Reply-To: <66128@nixpkgs.nixlore.dev>
References: <66128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66128/commits/7b470c1ccffa58bd9630ef2933427d797ab82342
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfive/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
index 4b02d651929b..901462b31439 100644
--- a/pkgs/development/libraries/libfive/default.nix
+++ b/pkgs/development/libraries/libfive/default.nix
@@ -4,13 +4,13 @@ zlib, libpng, boost, qt5, guile
 
 stdenv.mkDerivation rec {
   name = "libfive-${version}";
-  version = "2018-07-01";
+  version = "2019-08-05";
 
   src = fetchFromGitHub {
     owner  = "libfive";
     repo   = "libfive";
-    rev    = "0f517dde9521d751310a22f85ee69b2c84690267";
-    sha256 = "0bfxysf5f4ripgcv546il8wnw5p0d4s75kdjlwvj32549537hlz0";
+    rev    = "d0e6401";
+    sha256 = "0f8cyc04gjqlzs71cm2l1j6lf4kkksf0sqgz9jfpfsvdvs3q3n6w";
   };
   nativeBuildInputs = [ cmake ninja pkgconfig ];
   buildInputs = [ eigen zlib libpng boost qt5.qtimageformats guile ];
