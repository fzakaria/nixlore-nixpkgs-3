From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] libmediainfo: 26.10 -> 26.12
Date: Sat, 02 Jan 2027 14:10:29 +0000
Message-ID: <610635.patch.93d5c6ff25ea@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/93d5c6ff25eaaa3910ea91fbad64d6fc1d2f7350
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MediaArea/MediaInfo/releases/tag/v26.12
---
 pkgs/by-name/li/libmediainfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmediainfo/package.nix b/pkgs/by-name/li/libmediainfo/package.nix
index d563cb7ab009..781cf0c58eb7 100644
--- a/pkgs/by-name/li/libmediainfo/package.nix
+++ b/pkgs/by-name/li/libmediainfo/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmediainfo";
-  version = "26.10";
+  version = "26.12";
 
   src = fetchurl {
     url = "https://mediaarea.net/download/source/libmediainfo/${finalAttrs.version}/libmediainfo_${finalAttrs.version}.tar.xz";
-    hash = "sha256-qAb9NlklSaA+gQSG9BWmhY1NjxQGa/vpezKkR81etZA=";
+    hash = "sha256-nSQMi1X6VYHquO90It+mDTgMVfJQPHk/tFO7ayqIQTo=";
   };
 
   nativeBuildInputs = [
