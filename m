From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] xdg-desktop-portal-cosmic: remove xdg-desktop-portal
Date: Mon, 14 Dec 2026 17:54:37 +0000
Message-ID: <602412.patch.adcc9603b63a@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/adcc9603b63a44ed0424fa610e3889135ae74f3c
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 54fc516cf825..7002e2694ec5 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -14,7 +14,6 @@
   gst_all_1,
   cosmic-wallpapers,
   nix-update-script,
-  xdg-desktop-portal,
   nixosTests,
   enableHardwareAcceleration ? false,
 }:
@@ -49,7 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     libgbm
     pipewire
-    xdg-desktop-portal
     zstd
   ];
 
