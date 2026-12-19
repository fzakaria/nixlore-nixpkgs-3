From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] gnome-shell: 50.6 -> 50.7
Date: Sat, 19 Dec 2026 00:19:51 +0000
Message-ID: <604457.patch.e2cad3c540d4@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/e2cad3c540d40e0624a5b0d590855b807539086d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/50.6...50.7

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/gn/gnome-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index be90c68b4b60..b3e5e9aebdff 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell";
-  version = "50.6";
+  version = "50.7";
 
   outputs = [
     "out"
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${lib.versions.major finalAttrs.version}/gnome-shell-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6a2ZlIx/UOtPazB7JBteYK2Dg67d+QgTnkYB3EZjeuI=";
+    hash = "sha256-8kD4EqNxysLJInPRkGB8gXrkh0H3obtQEAq58+qxIAI=";
   };
 
   patches = [
