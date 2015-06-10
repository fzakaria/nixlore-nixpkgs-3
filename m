From: "Robbin C" <robbinch33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dvd-slideshow: Removed dot at the end.
Date: Wed, 10 Jun 2015 09:58:37 +0000
Message-ID: <8263.patch.9d749881d689@nixpkgs.nixlore.dev>
In-Reply-To: <8263@nixpkgs.nixlore.dev>
References: <8263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8263/commits/9d749881d68949107b127cbf44843ed9a1ea2de8
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/dvd-slideshow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/dvd-slideshow/default.nix b/pkgs/applications/video/dvd-slideshow/default.nix
index 94e19cb73274..a6197c2e6e13 100644
--- a/pkgs/applications/video/dvd-slideshow/default.nix
+++ b/pkgs/applications/video/dvd-slideshow/default.nix
@@ -60,7 +60,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "Suite of command line programs that creates a slideshow-style video from groups of pictures.";
+    description = "Suite of command line programs that creates a slideshow-style video from groups of pictures";
     homepage = http://dvd-slideshow.sourceforge.net/wiki/Main_Page;
     license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.linux;
