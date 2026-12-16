From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.ImageExifTool: 13.68 -> 13.69
Date: Wed, 16 Dec 2026 17:44:33 +0000
Message-ID: <603299.patch.f22680f7af90@nixpkgs.nixlore.dev>
In-Reply-To: <603299@nixpkgs.nixlore.dev>
References: <603299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603299/commits/f22680f7af9000e24ffbc36ce191505d1ecc5eba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exiftool/exiftool/compare/13.68...13.69

Changelog: https://exiftool.org/history.html
---
 pkgs/development/perl-modules/ImageExifTool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
index 38c0dee189ba..d2c385cfcd8e 100644
--- a/pkgs/development/perl-modules/ImageExifTool/default.nix
+++ b/pkgs/development/perl-modules/ImageExifTool/default.nix
@@ -12,13 +12,13 @@
 
 buildPerlPackage rec {
   pname = "Image-ExifTool";
-  version = "13.68";
+  version = "13.69";
 
   src = fetchFromGitHub {
     owner = "exiftool";
     repo = "exiftool";
     tag = version;
-    hash = "sha256-7p0L8QJQs2TiZOGU/F0nHqs+ATuyAiUug9Y7l8D3Whg=";
+    hash = "sha256-uWULTv8/co6YDLeTAyWQa7yZk3+zBI0RZxXYLnbmcm4=";
   };
 
   postPatch = ''
