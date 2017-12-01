From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/42] udunits: use https instead of http for homepage url
Date: Fri, 01 Dec 2017 20:59:29 +0000
Message-ID: <32241.patch.a941856f0186@nixpkgs.nixlore.dev>
In-Reply-To: <32241@nixpkgs.nixlore.dev>
References: <32241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32241/commits/a941856f0186ac18a9bbbea02f521123598418a3
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/udunits/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/udunits/default.nix b/pkgs/development/libraries/udunits/default.nix
index 8fa974a95e24..b8ffc16f9052 100644
--- a/pkgs/development/libraries/udunits/default.nix
+++ b/pkgs/development/libraries/udunits/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     buildInputs = [ expat ];
 
     meta = with stdenv.lib; {
-      homepage = http://www.unidata.ucar.edu/software/udunits/;
+      homepage = https://www.unidata.ucar.edu/software/udunits/;
       description = "A C-based package for the programatic handling of units of physical quantities";
       license = licenses.bsdOriginal;
       platforms = platforms.linux;
