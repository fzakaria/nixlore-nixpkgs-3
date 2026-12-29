From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] gnome-maps: 51.2 -> 51.3
Date: Tue, 29 Dec 2026 22:18:20 +0000
Message-ID: <609170.patch.9b57083d1238@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/9b57083d1238f36220ed944c89ab9d8437a03a68
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/51.2...51.3

(cherry picked from commit d9892b635e2647f5fdb16648a7a6cd87207a2147)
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
