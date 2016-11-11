From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libLAS: 1.8.0 -> 1.8.1
Date: Fri, 11 Nov 2016 02:55:34 +0000
Message-ID: <20331.patch.7897a6613e74@nixpkgs.nixlore.dev>
In-Reply-To: <20331@nixpkgs.nixlore.dev>
References: <20331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20331/commits/7897a6613e7440343b7743fef28bafcd75812015
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libLAS/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libLAS/default.nix b/pkgs/development/libraries/libLAS/default.nix
index c67b3701ec91..20531adcd1c7 100644
--- a/pkgs/development/libraries/libLAS/default.nix
+++ b/pkgs/development/libraries/libLAS/default.nix
@@ -1,15 +1,15 @@
 { stdenv, fetchurl, boost, cmake, gdal, libgeotiff, libtiff, LASzip }:
 
 stdenv.mkDerivation rec {
-  name = "libLAS-1.8.0";
+  name = "libLAS-1.8.1";
 
   src = fetchurl {
 
     url = "http://download.osgeo.org/liblas/${name}.tar.bz2";
-    md5 = "599881281d45db4ce9adb2d75458391e";
+    sha256 = "0xjfxb3ydvr2258ji3spzyf81g9caap19ql2pk91wiivqsc4mnws";
   };
 
-  buildInputs = [ boost cmake gdal libgeotiff libtiff LASzip];
+  buildInputs = [ boost cmake gdal libgeotiff libtiff LASzip ];
 
 
   meta = {
