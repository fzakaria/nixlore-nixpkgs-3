From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/83] vbam: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:38 +0000
Message-ID: <38858.patch.e00b03b10280@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/e00b03b102809337c98e770d2c60dcbb86e43054
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/vbam/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
index 66ea5b125757..5e7e2d4ef09c 100644
--- a/pkgs/misc/emulators/vbam/default.nix
+++ b/pkgs/misc/emulators/vbam/default.nix
@@ -4,7 +4,6 @@
 , fetchFromGitHub
 , ffmpeg
 , gettext
-, gtk2-x11
 , libpng
 , libpthreadstubs
 , libXdmcp
@@ -14,7 +13,7 @@
 , pkgconfig
 , SDL2
 , sfml
-, wxGTK
+, wxGTK_3
 , zip
 , zlib
 }:
@@ -34,13 +33,13 @@ stdenv.mkDerivation rec {
     cmake
     ffmpeg
     gettext
-    gtk2-x11
     libGLU_combined
     openal
     pkgconfig
     SDL2
     sfml
-    wxGTK
+    wxGTK_3
+    wxGTK_3.gtk
     zip
     zlib
   ];
