From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.24.1 -> 4.24.2
Date: Sun, 27 Dec 2026 20:03:20 +0000
Message-ID: <608194.patch.6a4783227188@nixpkgs.nixlore.dev>
In-Reply-To: <608194@nixpkgs.nixlore.dev>
References: <608194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608194/commits/6a47832271886e57145fb9ddf5026c0402100ccf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk/-/compare/4.24.1...4.24.2

(cherry picked from commit 4785edf1b15ba5052b198f5c75c969f5ffe393af)
---
 pkgs/by-name/gt/gtk4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index de84e7601427..a6b75d88f8db 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -75,7 +75,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.24.1";
+  version = "4.24.2";
 
   outputs = [
     "out"
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6Yq+cg4WEpyMD1B2He4KLpriR4BV4xAY9s+Xf89lE+k=";
+    hash = "sha256-BVYavCXRsUABNr95q2iDDLSwU9GSKul+VRs/GXVb88s=";
   };
 
   depsBuildBuild = [
