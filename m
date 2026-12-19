From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] gnome-maps: 50.5 -> 50.6
Date: Sat, 19 Dec 2026 00:19:50 +0000
Message-ID: <604457.patch.3bcca86e113b@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/3bcca86e113b3c13d2dac70f6bc5a79a4a52ab75
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/50.5...50.6

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/gn/gnome-maps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
index 6feabb5a7ba0..0234b5be6304 100644
--- a/pkgs/by-name/gn/gnome-maps/package.nix
+++ b/pkgs/by-name/gn/gnome-maps/package.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-maps";
-  version = "50.5";
+  version = "50.6";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-maps/${lib.versions.major finalAttrs.version}/gnome-maps-${finalAttrs.version}.tar.xz";
-    hash = "sha256-zUtwISjr7UEourEEiRc7mv0Mn1TwpOqUJAag0GSOayY=";
+    hash = "sha256-Ud+pShyZ9jssHr3jSeMOzDR5KYnEAHo6dN0TKnhFTmo=";
   };
 
   doCheck = !stdenv.hostPlatform.isDarwin;
