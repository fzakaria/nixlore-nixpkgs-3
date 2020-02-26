From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] houdini: formatting fix
Date: Wed, 26 Feb 2020 12:11:12 +0000
Message-ID: <81113.patch.8a21e6722a05@nixpkgs.nixlore.dev>
In-Reply-To: <81113@nixpkgs.nixlore.dev>
References: <81113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81113/commits/8a21e6722a052967d5a8093cea04139f2cc7ef7b
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/houdini/runtime.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index bc0a2bbff84a..8436b66719f7 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, requireFile, zlib, libpng, libSM, libICE, fontconfig, xorg, libGLU, libGL, alsa-lib, dbus, xkeyboardconfig, nss, nspr, expat, pciutils, libxkbcommon, bc, addOpenGLRunpath }:
+{ lib, stdenv, requireFile, zlib, libpng, libSM, libICE, fontconfig, xorg, libGLU, libGL, alsa-lib
+, dbus, xkeyboardconfig, nss, nspr, expat, pciutils, libxkbcommon, bc, addOpenGLRunpath
+}:
 
 let
   # NOTE: Some dependencies only show in errors when run with QT_DEBUG_PLUGINS=1
@@ -84,4 +86,3 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ canndrew kwohlfahrt ];
   };
 }
-
