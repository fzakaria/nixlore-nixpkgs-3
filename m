From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] djv, tlrender, feather-tk: add VuiMuich to maintainers
Date: Fri, 18 Dec 2026 12:16:20 +0000
Message-ID: <604187.patch.b3c82aa27994@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/b3c82aa27994604f048f604e2965bea7a75fd04e
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djv/package.nix        | 5 ++++-
 pkgs/by-name/fe/feather-tk/package.nix | 5 ++++-
 pkgs/by-name/tl/tlrender/package.nix   | 5 ++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index ac4de67e561c..da960ca44c3f 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -80,7 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Professional review software for VFX, animation, and film production";
     homepage = "https://darbyjohnston.github.io/DJV/";
     platforms = with lib.platforms; linux ++ darwin;
-    maintainers = with lib.maintainers; [ blitz ];
+    maintainers = with lib.maintainers; [
+      blitz
+      vuimuich
+    ];
     license = lib.licenses.bsd3;
     mainProgram = "djv";
   };
diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index a7027b3a2c91..3634f8818361 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -93,7 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight toolkit for building cross-platform applications";
     homepage = "https://github.com/grizzlypeak3d/feather-tk";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ liberodark ];
+    maintainers = with lib.maintainers; [
+      liberodark
+      vuimuich
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     badPlatforms = [
       # Broken on darwin with latest SDK, see https://github.com/grizzlypeak3d/feather-tk/issues/1
diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index 28b3fd0aa255..4448fa30796d 100644
--- a/pkgs/by-name/tl/tlrender/package.nix
+++ b/pkgs/by-name/tl/tlrender/package.nix
@@ -130,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/grizzlypeak3d/tlRender";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ yzx9 ];
+    maintainers = with lib.maintainers; [
+      yzx9
+      vuimuich
+    ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
