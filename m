From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wpsoffice: remove specific output names
Date: Tue, 14 Apr 2020 10:04:06 +0000
Message-ID: <85211.patch.a20cc371e576@nixpkgs.nixlore.dev>
In-Reply-To: <85211@nixpkgs.nixlore.dev>
References: <85211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85211/commits/a20cc371e576c8c51c2ee9f9d2cdc8b0f801ce57
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/wpsoffice/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index 5f1fb929e280..2d8f4d18621c 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -71,8 +71,8 @@ stdenv.mkDerivation rec{
     cairo
     dbus.lib
     expat
-    ffmpeg_3.out
-    fontconfig.lib
+    ffmpeg_3
+    fontconfig
     freetype
     gdk-pixbuf
     glib
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec{
     libXrender
     libXtst
     libpng12
-    libtool.lib
+    libtool
     libuuid
     libxcb
     libxml2
