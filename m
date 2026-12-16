From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gspell: 1.14.4 -> 1.14.6
Date: Wed, 16 Dec 2026 21:37:19 +0000
Message-ID: <603419.patch.7456ff8177b6@nixpkgs.nixlore.dev>
In-Reply-To: <603419@nixpkgs.nixlore.dev>
References: <603419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603419/commits/7456ff8177b687615ff5e7254430272bfaa98285
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/gspell/-/blob/1.14.6/NEWS?ref_type=tags
---
 pkgs/by-name/gs/gspell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gspell/package.nix b/pkgs/by-name/gs/gspell/package.nix
index d0b0af2b7e26..99d71f53c2fa 100644
--- a/pkgs/by-name/gs/gspell/package.nix
+++ b/pkgs/by-name/gs/gspell/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gspell";
-  version = "1.14.4";
+  version = "1.14.6";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gspell/${lib.versions.majorMinor version}/gspell-${version}.tar.xz";
-    hash = "sha256-5zqJ1oxw+HSK77aw9c/f7D/xc89ESYN/1ssX0en89IY=";
+    hash = "sha256-0CpvH/PPMkeY8YQGKmd3MC70syXeqyd9hGnTgWxpKC0=";
   };
 
   nativeBuildInputs = [
