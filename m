From: "Dirk Lemstra" <dirk@git.imagemagick.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed repo for ImageMagick 6 (#39276)
Date: Sat, 21 Apr 2018 08:44:50 +0000
Message-ID: <39294.patch.5d3c7ff2e101@nixpkgs.nixlore.dev>
In-Reply-To: <39294@nixpkgs.nixlore.dev>
References: <39294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39294/commits/5d3c7ff2e101ec155b025ff4ffe409a16dba9706
X-GitHub-Login: dlemstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ImageMagick/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index be3a369c28b6..4bbc34bb7bb6 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
-    repo = "ImageMagick";
+    repo = "ImageMagick6";
     rev = cfg.version;
     inherit (cfg) sha256;
   };
