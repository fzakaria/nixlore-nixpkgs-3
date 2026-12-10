From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] gnome-boxes: 50.0 -> 50.1
Date: Thu, 10 Dec 2026 21:53:06 +0000
Message-ID: <600515.patch.3bf007601d0f@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/3bf007601d0f8cced828f455a56a79c531427908
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215306._Xexa-TNDcYNzOkGPHvhzZLIhqh_fpl9Ta_ZUN6vojo@z>

https://gitlab.gnome.org/GNOME/gnome-boxes/-/compare/50.0...50.1
---
 pkgs/by-name/gn/gnome-boxes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-boxes/package.nix b/pkgs/by-name/gn/gnome-boxes/package.nix
index 291511cfb19d..2b8f2b6b8678 100644
--- a/pkgs/by-name/gn/gnome-boxes/package.nix
+++ b/pkgs/by-name/gn/gnome-boxes/package.nix
@@ -50,11 +50,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-boxes";
-  version = "50.0";
+  version = "50.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-boxes/${lib.versions.major finalAttrs.version}/gnome-boxes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/Wpd4Y0QkJRsqZ8fWjSqPhXcgYP2pyIm6NFQShNnLWc=";
+    hash = "sha256-5JSf3LvVsAS7DupsNAtK70GHa2Dpi9hHeTZvOtOgZ3s=";
   };
 
   patches = [
