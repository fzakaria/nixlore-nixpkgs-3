From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: 1.58.2 -> 1.58.3
Date: Sat, 19 Dec 2026 13:42:52 +0000
Message-ID: <604660.patch.1eb61def2a3d@nixpkgs.nixlore.dev>
In-Reply-To: <604660@nixpkgs.nixlore.dev>
References: <604660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604660/commits/1eb61def2a3db0b5a6bc81939db691e861933527
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/compare/1.58.2...1.58.3

(cherry picked from commit baf6252e624ef04a490913d05aa9534a62778e01)
---
 pkgs/by-name/pa/pango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index d6c9ffd942dc..2926be6a1c31 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pango";
-  version = "1.58.2";
+  version = "1.58.3";
 
   outputs = [
     "bin"
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/pango/${lib.versions.majorMinor finalAttrs.version}/pango-${finalAttrs.version}.tar.xz";
-    hash = "sha256-NCOFtso7fHNFXXyAoTt9vkSJ4AvDvUxb1u1NzkIeN0o=";
+    hash = "sha256-urJBHii/qSaZe+mEZ2HKZ/brMz9X071u8n/Fdvmjiqw=";
   };
 
   depsBuildBuild = [
