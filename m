From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] imagemagick: 7.1.2-37 -> 7.1.2-38
Date: Sat, 12 Dec 2026 15:19:38 +0000
Message-ID: <601400.patch.13e0ef2a9105@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/13e0ef2a91059b9b270451676eaee44d5512cdeb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151938.yHOUIz9yH4939_EEgjGIyvIH99ctbtM20Yb13W8JjU4@z>

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-37...7.1.2-38

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 489851595e9d..aadadcf3314c 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -69,13 +69,13 @@ assert libraqmSupport -> freetypeSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-37";
+  version = "7.1.2-38";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-pHnh/LzyxTYIkvrBu4L4ZsnWA1ZmnSPNyVjNYSvwLas=";
+    hash = "sha256-pmVlfiIUVwFRDA8/H8aXTsErP31rlmjiv1QTJkbVH0E=";
   };
 
   outputs = [
