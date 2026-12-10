From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] gnome-maps: 51.2 -> 51.3
Date: Thu, 10 Dec 2026 21:53:08 +0000
Message-ID: <600515.patch.d9892b635e26@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/d9892b635e2647f5fdb16648a7a6cd87207a2147
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215308.RA73aZUIIK_S0EUaEYspgRFCmpypdICdsTIaEpzq5-o@z>

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/51.2...51.3
---
 pkgs/by-name/gn/gnome-maps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
index 34feca17b896..ee7e65d9effa 100644
--- a/pkgs/by-name/gn/gnome-maps/package.nix
+++ b/pkgs/by-name/gn/gnome-maps/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-maps";
-  version = "51.2";
+  version = "51.3";
 
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-maps/${lib.versions.major finalAttrs.version}/gnome-maps-${finalAttrs.version}.tar.xz";
-    hash = "sha256-gQOIgqBXcCutCZGrn6ouLw1iH777IvSQE3EEJf84/Vo=";
+    hash = "sha256-3FwgBCGYQpcuAbHcI7CGPIZd3LuV45bZMpSMVdb8cTY=";
   };
 
   doCheck = !stdenv.hostPlatform.isDarwin;
