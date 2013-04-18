From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Forgot mesa90x references in the previous commit.
Date: Thu, 18 Apr 2013 03:08:48 +0000
Message-ID: <469.patch.7255ac3a13bc@nixpkgs.nixlore.dev>
In-Reply-To: <469@nixpkgs.nixlore.dev>
References: <469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469/commits/7255ac3a13bc91ff340276be75255c5fbb6941af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 0f5f5d6bfcdf..1d442542446b 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, wayland, mesa90x, libxkbcommon, pixman
+{ stdenv, fetchurl, pkgconfig, wayland, mesa, libxkbcommon, pixman
 , cairo, libxcb, libXcursor, x11, udev, libdrm, mtdev
 , libjpeg, pam, autoconf, automake, libtool }:
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "0g2k82pnlxl8b70ykazj7kn8xffjfsmgcgx427qdrm4083z2hgm0";
   };
 
-  buildInputs = [ pkgconfig wayland mesa90x libxkbcommon pixman
+  buildInputs = [ pkgconfig wayland mesa libxkbcommon pixman
     cairo libxcb libXcursor x11 udev libdrm mtdev
     libjpeg pam autoconf automake libtool ];
 
