From: "Kovacsics Robert (rmk35)" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated remind package name (otherwise unchanged).
Date: Fri, 19 Dec 2014 16:52:14 +0000
Message-ID: <5400.patch.caa521c8d260@nixpkgs.nixlore.dev>
In-Reply-To: <5400@nixpkgs.nixlore.dev>
References: <5400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5400/commits/caa521c8d260fa1167bb56b898a99d2db73767bf
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added myself to the maintainers list.
---
 pkgs/tools/misc/remind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/remind/default.nix b/pkgs/tools/misc/remind/default.nix
index 95d3b5f183f3..18137312a3d1 100644
--- a/pkgs/tools/misc/remind/default.nix
+++ b/pkgs/tools/misc/remind/default.nix
@@ -1,7 +1,7 @@
 {stdenv, fetchurl} :
 
 stdenv.mkDerivation {
-  name = "remind-3.1.8";
+  name = "remind-3.1.13";
   src = fetchurl {
     url = http://www.roaringpenguin.com/files/download/remind-03.01.13.tar.gz;
     sha256 = "0kzw1d53nlj90qfsibbs2gkzp1hamqqxpj57ip4kz1j1xgan69ng";
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     homepage = http://www.roaringpenguin.com/products/remind;
     description = "Sophisticated calendar and alarm program for the console";
     license = stdenv.lib.licenses.gpl2;
-    maintainers = with stdenv.lib.maintainers; [viric raskin];
+    maintainers = with stdenv.lib.maintainers; [viric raskin kovirobi];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
