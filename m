From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_014/100]_gnome-photos:_3.32.1_=E2=86=92_3.34.0?=
Date: Thu, 12 Sep 2019 19:07:37 +0000
Message-ID: <68608.patch.506c899d4475@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608/commits/506c899d4475390f86ed5cc64130a966e32f8521
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gnome-photos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/gnome-photos/default.nix b/pkgs/applications/graphics/gnome-photos/default.nix
index ea4cf986f399..0eb4f21e53ca 100644
--- a/pkgs/applications/graphics/gnome-photos/default.nix
+++ b/pkgs/applications/graphics/gnome-photos/default.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-photos";
-  version = "3.32.1";
+  version = "3.34.0";
 
   outputs = [ "out" "installedTests" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0nxa2jz1g73wypdsj19r4plf4hfkhs9mpl7gbhsiyqp1rkn84ahn";
+    sha256 = "12j455id5g616cn0nnj73v83aqgpavrsqszw1r5yhbpyc76lg03m";
   };
 
   patches = [
