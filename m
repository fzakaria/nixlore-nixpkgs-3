From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/77] and another gdk_pixbuf rename
Date: Sun, 28 Jul 2019 08:01:11 +0000
Message-ID: <65497.patch.cd9846239a8e@nixpkgs.nixlore.dev>
In-Reply-To: <65497@nixpkgs.nixlore.dev>
References: <65497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65497/commits/cd9846239a8ef48a0630d80b0c5ebcead09b4219
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/fractal/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
index 0f1660096e6b..bacf6b4338ac 100644
--- a/pkgs/applications/networking/instant-messengers/fractal/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fractal/default.nix
@@ -19,7 +19,7 @@
 , sqlite
 , gst_all_1
 , cairo
-, gdk_pixbuf
+, gdk-pixbuf
 , gspell
 , wrapGAppsHook
 }:
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     cairo
     dbus
-    gdk_pixbuf
+    gdk-pixbuf
     glib
     gspell
     gst_all_1.gst-editing-services
