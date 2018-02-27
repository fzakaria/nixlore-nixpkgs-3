From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: 3.6.1 -> 3.6.2
Date: Tue, 27 Feb 2018 02:45:40 +0000
Message-ID: <35706.patch.77d32eba5406@nixpkgs.nixlore.dev>
In-Reply-To: <35706@nixpkgs.nixlore.dev>
References: <35706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35706/commits/77d32eba54069538eaf89e986b7ccdc95fdc372b
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2/bin/geos-config --version` and found version 3.6.2
- found 3.6.2 with grep in /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2
- found 3.6.2 in filename of file in /nix/store/1z3ldj647vpcdj0n4wdjnb3fl2ard1w2-geos-3.6.2
---
 pkgs/development/libraries/geos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
index de7111f6be36..24e3b4842faf 100644
--- a/pkgs/development/libraries/geos/default.nix
+++ b/pkgs/development/libraries/geos/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, fetchpatch, python }:
 
 stdenv.mkDerivation rec {
-  name = "geos-3.6.1";
+  name = "geos-3.6.2";
 
   src = fetchurl {
     url = "http://download.osgeo.org/geos/${name}.tar.bz2";
-    sha256 = "1icz31kd5sml2kdxhjznvmv33zfr6nig9l0i6bdcz9q9g8x4wbja";
+    sha256 = "0ak5szby29l9l0vy43dm5z2g92xzdky20q1gc1kah1fnhkgi6nh4";
   };
 
   enableParallelBuilding = true;
