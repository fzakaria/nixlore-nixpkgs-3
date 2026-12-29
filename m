From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] gnome-control-center: 51.1 -> 51.2.1
Date: Tue, 29 Dec 2026 22:18:19 +0000
Message-ID: <609170.patch.0545110a2749@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/0545110a274969c7591003b9e11760e348dbdea2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-control-center/-/compare/51.1...51.2.1

(cherry picked from commit c5876fe3fc1825fc95a98a849275f7af1ef1dea3)
---
 pkgs/by-name/gn/gnome-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 51dfb24785d1..e0793bf5835f 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -79,11 +79,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-control-center";
-  version = "51.1";
+  version = "51.2.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-control-center/${lib.versions.major finalAttrs.version}/gnome-control-center-${finalAttrs.version}.tar.xz";
-    hash = "sha256-EFSXbC8Zd/dwuhNLhy9UfInbcAXkQi8JqW1SE3nAg8s=";
+    hash = "sha256-batn6rUOyEKuVceXsYC4U7io0/ApLPQyWggfu1t1/8E=";
   };
 
   patches = [
