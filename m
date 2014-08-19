From: =?utf-8?q?R=C3=BCdiger_Sonderfeld?= <ruediger@c-plusplus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smplayer: Update to 14.3.0.
Date: Tue, 19 Aug 2014 14:30:56 +0000
Message-ID: <3677.patch.1c4e47dd9b64@nixpkgs.nixlore.dev>
In-Reply-To: <3677@nixpkgs.nixlore.dev>
References: <3677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3677/commits/1c4e47dd9b64e86889830634035db9381792b041
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires mplayer to be compiled with FriBiDi support (4de6b9a).
---
 pkgs/applications/video/smplayer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/smplayer/default.nix b/pkgs/applications/video/smplayer/default.nix
index 8bd5b7c6160a..018be742a160 100644
--- a/pkgs/applications/video/smplayer/default.nix
+++ b/pkgs/applications/video/smplayer/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, qt4 }:
 
 stdenv.mkDerivation rec {
-  name = "smplayer-0.8.6";
+  name = "smplayer-14.3.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/smplayer/${name}.tar.bz2";
-    sha256 = "1p70929j8prc4mgqxvsbcjxy8zwp4r9jk0mp0iddxl7vfyck74g0";
+    sha256 = "9b8db20043d1528ee5c6054526779e88a172d2c757429bd7095c794d65ecbc18";
   };
 
   buildInputs = [ qt4 ];
