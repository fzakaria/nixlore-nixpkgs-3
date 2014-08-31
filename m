From: "Danyil Bohdan" <danyil.bohdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tcl2048: update to 0.2.6
Date: Sun, 31 Aug 2014 09:09:51 +0000
Message-ID: <3889.patch.327cab298eae@nixpkgs.nixlore.dev>
In-Reply-To: <3889@nixpkgs.nixlore.dev>
References: <3889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3889/commits/327cab298eae1928d4ec0662e570002244ea5846
X-GitHub-Login: dbohdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tcl2048/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/tcl2048/default.nix b/pkgs/games/tcl2048/default.nix
index 4f8818ac39a8..7678242f4330 100644
--- a/pkgs/games/tcl2048/default.nix
+++ b/pkgs/games/tcl2048/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, tcl, tcllib }:
 
 stdenv.mkDerivation {
-  name = "tcl2048-0.2.5";
+  name = "tcl2048-0.2.6";
 
   src = fetchurl {
-    url = https://raw.githubusercontent.com/dbohdan/2048-tcl/v0.2.5/2048.tcl;
-    sha256 = "b0d6e8a31dce8c1ca8dbbb8c513b50fbfb9cd6a313201941fa15531165bf68ce";
+    url = https://raw.githubusercontent.com/dbohdan/2048-tcl/v0.2.6/2048.tcl;
+    sha256 = "3a6466a214c538daec8e2d08e0c1467f10f770c74e5897bea642134e22016730";
   };
 
   builder = ./builder.sh;
