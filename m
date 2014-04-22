From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] steam-chrootenv: fix indentation
Date: Tue, 22 Apr 2014 23:19:29 +0000
Message-ID: <2355.patch.24e38331fa1d@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355/commits/24e38331fa1d1e920a0ce2604166d1c097cad3f3
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 72 +++++++++++++++++-----------------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 4844e6a5c875..75bbca67ab07 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -18,47 +18,47 @@ buildFHSChrootEnv {
     ;
 
   multiPkgs = pkgs:
-      [ pkgs.cairo
-        pkgs.glib
-        pkgs.gtk
-        pkgs.gdk_pixbuf
-        pkgs.pango
+    [ pkgs.cairo
+      pkgs.glib
+      pkgs.gtk
+      pkgs.gdk_pixbuf
+      pkgs.pango
 
-        pkgs.freetype
-        pkgs.xlibs.libICE
-        pkgs.xlibs.libSM
-        pkgs.xlibs.libX11
-        pkgs.xlibs.libXau
-        pkgs.xlibs.libxcb
-        pkgs.xlibs.libXcursor
-        pkgs.xlibs.libXdamage
-        pkgs.xlibs.libXdmcp
-        pkgs.xlibs.libXext
-        pkgs.xlibs.libXfixes
-        pkgs.xlibs.libXi
-        pkgs.xlibs.libXinerama
-        pkgs.xlibs.libXrandr
-        pkgs.xlibs.libXrender
-        pkgs.xlibs.libXScrnSaver
-        pkgs.xlibs.libXtst
-        pkgs.xlibs.libXxf86vm
+      pkgs.freetype
+      pkgs.xlibs.libICE
+      pkgs.xlibs.libSM
+      pkgs.xlibs.libX11
+      pkgs.xlibs.libXau
+      pkgs.xlibs.libxcb
+      pkgs.xlibs.libXcursor
+      pkgs.xlibs.libXdamage
+      pkgs.xlibs.libXdmcp
+      pkgs.xlibs.libXext
+      pkgs.xlibs.libXfixes
+      pkgs.xlibs.libXi
+      pkgs.xlibs.libXinerama
+      pkgs.xlibs.libXrandr
+      pkgs.xlibs.libXrender
+      pkgs.xlibs.libXScrnSaver
+      pkgs.xlibs.libXtst
+      pkgs.xlibs.libXxf86vm
 
-        pkgs.ffmpeg
-        pkgs.libpng12
-        pkgs.mesa
-        pkgs.SDL
-        pkgs.SDL2
+      pkgs.ffmpeg
+      pkgs.libpng12
+      pkgs.mesa
+      pkgs.SDL
+      pkgs.SDL2
 
-        pkgs.libgcrypt
-        pkgs.zlib
+      pkgs.libgcrypt
+      pkgs.zlib
 
-        pkgs.alsaLib
-        pkgs.libvorbis
-        pkgs.openal
-        pkgs.pulseaudio
+      pkgs.alsaLib
+      pkgs.libvorbis
+      pkgs.openal
+      pkgs.pulseaudio
 
-        pkgs.flashplayer
-      ];
+      pkgs.flashplayer
+    ];
 
   extraBuildCommandsMulti = ''
     cd usr/lib
