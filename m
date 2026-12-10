From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] gnome-software: 51.0 -> 51.1
Date: Thu, 10 Dec 2026 21:53:12 +0000
Message-ID: <600515.patch.2f90a36af5a4@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/2f90a36af5a4e289ccfad5338bee605b6b766ef3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215312.GGYyfMsdYj08m8YBtW8Vkp10tett58uVCDxvU380pu4@z>

https://gitlab.gnome.org/GNOME/gnome-software/-/compare/51.0...51.1
---
 pkgs/by-name/gn/gnome-software/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-software/package.nix b/pkgs/by-name/gn/gnome-software/package.nix
index 75ccce9aec17..4a3cdb215546 100644
--- a/pkgs/by-name/gn/gnome-software/package.nix
+++ b/pkgs/by-name/gn/gnome-software/package.nix
@@ -49,11 +49,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-software";
-  version = "51.0";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-software/${lib.versions.major finalAttrs.version}/gnome-software-${finalAttrs.version}.tar.xz";
-    hash = "sha256-g0tgNeYeNt1yM56z4V0pm0cq4LOTRnpbs2uwBF4LoSM=";
+    hash = "sha256-ZQGx1+SZv7gAnwjvozOcpjabw47jNcw9+2faeyq3Eok=";
   };
 
   patches = [
