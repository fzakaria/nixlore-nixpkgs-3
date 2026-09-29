From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelflasher: 10.0.0.0 -> 12.3.2.0
Date: Tue, 29 Sep 2026 20:51:25 +0000
Message-ID: <568379.patch.780f5b77c16c@nixpkgs.nixlore.dev>
In-Reply-To: <568379@nixpkgs.nixlore.dev>
References: <568379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568379/commits/780f5b77c16c3335180953995cf3f2f98e01d586
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index ea70380881f6..429a881db5d0 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -10,14 +10,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pixelflasher";
-  version = "10.0.0.0";
+  version = "12.3.2.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "badabing2005";
     repo = "PixelFlasher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wHdNpRElGlRzVlhSncSm9gTKWle+l5oxKE09R0iOO4A=";
+    hash = "sha256-enJe4gzTRK+fsyuRiUledmwpIcDER/fJ8cmy061ihu8=";
   };
 
   desktopItems = [
