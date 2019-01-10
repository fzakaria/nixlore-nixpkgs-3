From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 18:21:43 +0000
Message-ID: <53769.patch.ea1567e93adc@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769/commits/ea1567e93adcc36c2e9b3c38b86a85ce584f78da
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: tbenst <tbenst@gmail.com>
---
 pkgs/applications/science/biology/bftools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
index a72d861b2129..dc8d8684ee7d 100644
--- a/pkgs/applications/science/biology/bftools/default.nix
+++ b/pkgs/applications/science/biology/bftools/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included";
-    license = licenses.gpl3;
+    license = licenses.gpl2;
     platforms = platforms.all;
     homepage = https://www.openmicroscopy.org/bio-formats/;
     maintainers = [ maintainers.tbenst ];
