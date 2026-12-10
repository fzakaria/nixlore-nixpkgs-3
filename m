From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] gnome-control-center: 51.1 -> 51.2.1
Date: Thu, 10 Dec 2026 21:53:07 +0000
Message-ID: <600515.patch.c5876fe3fc18@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/c5876fe3fc1825fc95a98a849275f7af1ef1dea3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215307.zEfpGoM4wB25aE5FuJLxcDFV9qRZcS5jm_ibUJn8WGg@z>

https://gitlab.gnome.org/GNOME/gnome-control-center/-/compare/51.1...51.2.1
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
