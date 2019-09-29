From: "jedossa" <jefersonossa@s4n.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dotty: 0.18.1 -> 0.19.0-RC1
Date: Sun, 29 Sep 2019 23:31:28 +0000
Message-ID: <70037.patch.7dc7ddfa6a15@nixpkgs.nixlore.dev>
In-Reply-To: <70037@nixpkgs.nixlore.dev>
References: <70037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70037/commits/7dc7ddfa6a15cd604ec35cf2006b8d048258a411
X-GitHub-Login: jedossa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/dotty-bare.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/dotty-bare.nix b/pkgs/development/compilers/scala/dotty-bare.nix
index 9d18f7e51a29..3bcb71abaca4 100644
--- a/pkgs/development/compilers/scala/dotty-bare.nix
+++ b/pkgs/development/compilers/scala/dotty-bare.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, makeWrapper, jre, ncurses }:
 
 stdenv.mkDerivation rec {
-  version = "0.18.1";
+  version = "0.19.0-RC1";
   pname = "dotty-bare";
 
   src = fetchurl {
     url = "https://github.com/lampepfl/dotty/releases/download/${version}/dotty-${version}.tar.gz";
-    sha256 = "a9e102d8289b6367e737a523691f6ecfe01e1834719f8682f7f1d4cc3c33efed";
+    sha256 = "efdb1f19e24d1c3dcffea50a2f914f95ba0c5e9c87602c14e7b2aa3db79942fa";
   };
 
   propagatedBuildInputs = [ jre ncurses.dev ] ;
