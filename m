From: "Jeferson David Ossa" <jedossa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dotty: 0.14.0-RC1 -> 0.18.1
Date: Sun, 29 Sep 2019 23:31:26 +0000
Message-ID: <70037.patch.2930dcc0bb7e@nixpkgs.nixlore.dev>
In-Reply-To: <70037@nixpkgs.nixlore.dev>
References: <70037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70037/commits/2930dcc0bb7e54d6e87edbd53f4e4f1f0fecee20
X-GitHub-Login: jedossa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/dotty-bare.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/dotty-bare.nix b/pkgs/development/compilers/scala/dotty-bare.nix
index 5a01e295e49e..9d18f7e51a29 100644
--- a/pkgs/development/compilers/scala/dotty-bare.nix
+++ b/pkgs/development/compilers/scala/dotty-bare.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, makeWrapper, jre, ncurses }:
 
 stdenv.mkDerivation rec {
-  version = "0.14.0-RC1";
+  version = "0.18.1";
   pname = "dotty-bare";
 
   src = fetchurl {
     url = "https://github.com/lampepfl/dotty/releases/download/${version}/dotty-${version}.tar.gz";
-    sha256 = "0nrgsyhqjlpvnjqgb18pryr8q7knq3dq25jhp98s4wh76nssm1zr";
+    sha256 = "a9e102d8289b6367e737a523691f6ecfe01e1834719f8682f7f1d4cc3c33efed";
   };
 
   propagatedBuildInputs = [ jre ncurses.dev ] ;
