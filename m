From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] gst-libav: Update to upstream version 1.0.3.
Date: Fri, 01 Mar 2013 22:42:07 +0000
Message-ID: <350.patch.b8396cfb7e41@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/b8396cfb7e41358e1d1df6a4da8d225241b566e2
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gstreamer/gst-libav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-libav/default.nix b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
index 5e7fc2fe8147..e2b54d70b344 100644
--- a/pkgs/development/libraries/gstreamer/gst-libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
@@ -4,14 +4,14 @@
 
 stdenv.mkDerivation rec {
   name = "gst-libav-${version}";
-  version = "0.11.93";
+  version = "1.0.3";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-libav/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
     ];
-    sha256 = "d991612a12230c0efdbe54e97597acb554524c056bb0b2c7fd3838a88d9e5cf2";
+    sha256 = "5193f158e2554a9450325dbb0c60e8f4b6b8a9244ae10ea07d0f7418a0e07959";
   };
 
   preConfigure = "autoreconf -vfi";
