From: "Sibi" <psibi2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Thu, 29 Jan 2015 12:55:33 +0000
Message-ID: <6056.patch.c918586dd13f@nixpkgs.nixlore.dev>
In-Reply-To: <6056@nixpkgs.nixlore.dev>
References: <6056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6056/commits/c918586dd13f601356b94cb3efcf70a184ab4e1f
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change it to lowercase to according to the convention presented here: http://nixos.org/nixpkgs/manual/#chap-conventions

Thanks to goibhniu from #nixos for pointing me this.
---
 pkgs/applications/graphics/ImageMagick/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 8ae4bc2dd1b1..d95fdf17e939 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -30,7 +30,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "ImageMagick-${version}";
+  name = "imagemagick-${version}";
 
   src = fetchurl {
     url = "mirror://imagemagick/releases/${name}.tar.xz";
