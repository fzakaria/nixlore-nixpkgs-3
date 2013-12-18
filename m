From: "Dries Van Daele" <dries_van_daele@telenet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swi prolog version bump
Date: Wed, 18 Dec 2013 13:51:33 +0000
Message-ID: <1396.patch.fa56c60fe91b@nixpkgs.nixlore.dev>
In-Reply-To: <1396@nixpkgs.nixlore.dev>
References: <1396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1396/commits/fa56c60fe91b4b350e8c00e50f15bd7d80e2178c
X-GitHub-Login: DriesVanDaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swi-prolog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
index a2dae290f447..77069a8c02b3 100644
--- a/pkgs/development/compilers/swi-prolog/default.nix
+++ b/pkgs/development/compilers/swi-prolog/default.nix
@@ -3,14 +3,14 @@
    fontconfig }:
 
 let
-  version = "6.4.1";
+  version = "6.6.1";
 in
 stdenv.mkDerivation {
   name = "swi-prolog-${version}";
 
   src = fetchurl {
     url = "http://www.swi-prolog.org/download/stable/src/pl-${version}.tar.gz";
-    sha256 = "1szqqwypqfd0qr3sk0qlip1ar22kpqgba6b44klmr1aag0lrahs8";
+    sha256 = "033b7z60jd1907p9idaa3xzbid2aadhqcdwsa2g9c1c7q8fj1gy8";
   };
 
   buildInputs = [gmp readline openssl libjpeg unixODBC libXinerama
