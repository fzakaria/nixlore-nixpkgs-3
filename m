From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Update pkgs/development/compilers/sapmachine/default.nix
Date: Thu, 31 Oct 2019 20:29:35 +0000
Message-ID: <72385.patch.8d8d41ffb331@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/8d8d41ffb3316e72232c7b05392b2efb91f23e2d
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change name to pname (by Lassulus)

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/development/compilers/sapmachine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index c9aa86530dc0..cebcba755ae5 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -13,7 +13,7 @@ let
 in stdenv.mkDerivation rec {
   inherit version platform sha256 homepath;
 
-  name = "sapmachine";
+  pname = "sapmachine";
 
   src = fetchurl {
     url = "https://github.com/SAP/SapMachine/releases/download/sapmachine-${version}/sapmachine-jdk-${version}_${platform}-x64_bin.tar.gz";
