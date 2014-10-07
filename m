From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed the mirror:// download link for GDCM.
Date: Tue, 07 Oct 2014 05:18:36 +0000
Message-ID: <4407.patch.f5e7b089d00d@nixpkgs.nixlore.dev>
In-Reply-To: <4407@nixpkgs.nixlore.dev>
References: <4407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4407/commits/f5e7b089d00de40cf0f4958287bcb5fbef6586e6
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index ec7575a2d717..e100b82ae9ed 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   name = "gdcm-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/gdcm/gdcm%202.x/GDCM$20${version}/${name}.tar.bz2";
+    url = "mirror://sourceforge/gdcm/${name}.tar.bz2";
     sha256 = "07svgp7c928sw712gq6rx4h0c6wp2kr1n8fmxjlzb031l51jzkf5";
   };
 
