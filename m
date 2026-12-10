From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] gnome-shell: 51.1 -> 51.2
Date: Thu, 10 Dec 2026 21:53:11 +0000
Message-ID: <600515.patch.e3c166137071@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/e3c1661370710ef24c49be35f85da6e2413b281a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215311.9g1R6kLboSiPBINZKkCO0eEs3xC6dTRhFYCOiXd_OfE@z>

https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/51.1...51.2
---
 pkgs/by-name/gn/gnome-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index c7c76bbde594..dcaba2ffc7ed 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell";
-  version = "51.1";
+  version = "51.2";
 
   outputs = [
     "out"
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${lib.versions.major finalAttrs.version}/gnome-shell-${finalAttrs.version}.tar.xz";
-    hash = "sha256-wesI2WUaVn7V2bJ5E3HxiY5lfPRedeHYit77q4B5d9Y=";
+    hash = "sha256-cMlDnY8ZVqyvqS4wHD2V9PETdX2ywSc1YdBG0utfU5k=";
   };
 
   patches = [
