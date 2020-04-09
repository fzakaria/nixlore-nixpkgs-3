From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] herbstluftwm: remove glib
Date: Thu, 09 Apr 2020 21:25:23 +0000
Message-ID: <84853.patch.2af9e07c0850@nixpkgs.nixlore.dev>
In-Reply-To: <84853@nixpkgs.nixlore.dev>
References: <84853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84853/commits/2af9e07c08504304e56df2b3a8852b3dc4d6bd62
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no longer required, since it's C++ now.
---
 pkgs/applications/window-managers/herbstluftwm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index 9ef7ab24e5e5..47541a3fdb57 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation rec {
   ] ++ stdenv.lib.optional withDoc asciidoc;
 
   buildInputs = [
-    glib
     libX11
     libXext
     libXinerama
