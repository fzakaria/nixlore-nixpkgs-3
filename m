From: "John Chee" <cheecheeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirrors: more imagemagick mirrors
Date: Tue, 07 Jul 2015 23:51:03 +0000
Message-ID: <8695.patch.8959ae0a75f7@nixpkgs.nixlore.dev>
In-Reply-To: <8695@nixpkgs.nixlore.dev>
References: <8695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8695/commits/8959ae0a75f793f7818f157e8dc7ba4d9983170e
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more-or-less the mirrors modifications from #8302.
---
 pkgs/build-support/fetchurl/mirrors.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 1f5e92da88a1..2f6a4d36327c 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -153,7 +153,12 @@ rec {
   imagemagick = [
     http://www.imagemagick.org/download/
     ftp://ftp.sunet.se/pub/multimedia/graphics/ImageMagick/ # also contains older versions removed from most mirrors
+    http://ftp.sunet.se/pub/multimedia/graphics/ImageMagick/
     ftp://ftp.imagemagick.org/pub/ImageMagick/
+    http://ftp.fifi.org/ImageMagick/
+    ftp://ftp.fifi.org/ImageMagick/
+    http://imagemagick.mirrorcatalogs.com/
+    ftp://imagemagick.mirrorcatalogs.com/imagemagick
   ];
 
   # CPAN mirrors.
