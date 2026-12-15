From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiftool: 13.60 -> 13.68
Date: Tue, 15 Dec 2026 21:15:17 +0000
Message-ID: <602959.patch.d9dd23437209@nixpkgs.nixlore.dev>
In-Reply-To: <602959@nixpkgs.nixlore.dev>
References: <602959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602959/commits/d9dd234372092318dc836e2d71b5aceb60459511
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://metacpan.org/release/EXIFTOOL/Image-ExifTool-13.68/changes

fixes CVE-2026-151084

(cherry picked from commit 97ce9b0fc5696a86e035e8ba0e768339c90c362a)
---
 pkgs/development/perl-modules/ImageExifTool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
index 1b771595d9d6..38c0dee189ba 100644
--- a/pkgs/development/perl-modules/ImageExifTool/default.nix
+++ b/pkgs/development/perl-modules/ImageExifTool/default.nix
@@ -12,13 +12,13 @@
 
 buildPerlPackage rec {
   pname = "Image-ExifTool";
-  version = "13.60";
+  version = "13.68";
 
   src = fetchFromGitHub {
     owner = "exiftool";
     repo = "exiftool";
     tag = version;
-    hash = "sha256-o2qO1pL+XFRC8Xvr1YKG29nFblhqZit1x0He5fv40zA=";
+    hash = "sha256-7p0L8QJQs2TiZOGU/F0nHqs+ATuyAiUug9Y7l8D3Whg=";
   };
 
   postPatch = ''
