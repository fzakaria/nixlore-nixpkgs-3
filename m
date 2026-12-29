From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] gnome-boxes: 50.0 -> 50.1
Date: Tue, 29 Dec 2026 22:18:18 +0000
Message-ID: <609170.patch.353fdc330b58@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/353fdc330b582a06defc08dde1d05d387532a68c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-boxes/-/compare/50.0...50.1

(cherry picked from commit 3bf007601d0f8cced828f455a56a79c531427908)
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
