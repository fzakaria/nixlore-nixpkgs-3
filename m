From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: 7.2.5.6661 -> 7.3.0.7663
Date: Tue, 29 Dec 2026 11:44:04 +0000
Message-ID: <608896.patch.00fa6e10dc17@nixpkgs.nixlore.dev>
In-Reply-To: <608896@nixpkgs.nixlore.dev>
References: <608896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608896/commits/00fa6e10dc1727286a62a68668cf2fdc37181935
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom-us/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 5bf02b18ecb0..f113c1d70cdf 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -74,20 +74,20 @@ let
   # Zoom versions are released at different times per platform and often with different versions.
   # We write them on three lines like this (rather than using {}) so that the updater script can
   # find where to edit them.
-  versions.aarch64-darwin = "7.2.5.90525";
+  versions.aarch64-darwin = "7.3.0.93366";
 
   # This is the fallback version so that evaluation can produce a meaningful result.
-  versions.x86_64-linux = "7.2.5.6661";
+  versions.x86_64-linux = "7.3.0.7663";
 
   srcs = {
     aarch64-darwin = fetchurl {
       url = "https://zoom.us/client/${versions.aarch64-darwin}/zoomusInstallerFull.pkg?archType=arm64";
       name = "zoomusInstallerFull.pkg";
-      hash = "sha256-TCbr7YvSnOJYrJ2+Dysyf60KBzQkbqWIM5osxf0QUz4=";
+      hash = "sha256-rzszTQw/McLZ6unPFGyh7GOCV6szbrF741nl1n0JRZ4=";
     };
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${versions.x86_64-linux}/zoom_x86_64.pkg.tar.xz";
-      hash = "sha256-naN/ZvmLt2VyPCzzPifx7FGqhh9walTOzLeP7zQUglw=";
+      hash = "sha256-3jZfdYXy9bA6Mz2C8XD/qvnnWml5P9YHzCDTVeoFFxA=";
     };
   };
 
