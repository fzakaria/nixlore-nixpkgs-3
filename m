From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@andre-bubel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slic3r-prusa3d: fix sha256 for version 1.41.1
Date: Mon, 19 Nov 2018 13:17:44 +0000
Message-ID: <50720.patch.d9a02b82d9af@nixpkgs.nixlore.dev>
In-Reply-To: <50720@nixpkgs.nixlore.dev>
References: <50720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50720/commits/d9a02b82d9af2972fabc4f6ae2d90c1f3dcc6110
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release tag was updated a few days after the initial release.
---
 pkgs/applications/misc/slic3r/prusa3d.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
index cc9133257a0c..445d996f6057 100644
--- a/pkgs/applications/misc/slic3r/prusa3d.nix
+++ b/pkgs/applications/misc/slic3r/prusa3d.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "Slic3r";
-    sha256 = "0068wwsjwmnxql7653vy3labcyslzf17kr8xdr4lg2jplm022hvy";
+    sha256 = "0crjrll8cjpkllval6abrqzvzp8g3rnb4vmwi5vivw0jvdv3w5y7";
     rev = "version_${version}";
   };
 
