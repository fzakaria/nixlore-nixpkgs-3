From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Update pkgs/development/compilers/sapmachine/11.nix
Date: Thu, 31 Oct 2019 20:29:36 +0000
Message-ID: <72385.patch.b14744d0b7ab@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/b14744d0b7abfb2af0220ef48686922ec819844a
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change name to pname (by Lassulus)

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/development/compilers/sapmachine/11.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sapmachine/11.nix b/pkgs/development/compilers/sapmachine/11.nix
index 27d196d8f927..a8dfcfb79459 100644
--- a/pkgs/development/compilers/sapmachine/11.nix
+++ b/pkgs/development/compilers/sapmachine/11.nix
@@ -13,7 +13,7 @@ let
 in stdenv.mkDerivation rec {
   inherit version platform sha256 homepath;
 
-  name = "sapmachine";
+  pname = "sapmachine";
 
   src = fetchurl {
     url = "https://github.com/SAP/SapMachine/releases/download/sapmachine-${version}/sapmachine-jdk-${version}_${platform}-x64_bin.tar.gz";
