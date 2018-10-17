From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update license to GPLv2+
Date: Wed, 17 Oct 2018 08:00:31 +0000
Message-ID: <48610.patch.bd7eb66fc404@nixpkgs.nixlore.dev>
In-Reply-To: <48610@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610/commits/bd7eb66fc4041868a60f7123969fa322bc473b28
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index 416ec3de598a..0c6deb1c6357 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = https://getpolarized.io/;
     description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation.";
-    license = stdenv.lib.licenses.gpl1Plus;
+    license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.noneucat ];
   };
