From: "Jakub Skrzypnik" <jot.skrzyp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libconfig: 1.4.9 -> 1.5
Date: Thu, 03 Mar 2016 20:32:40 +0000
Message-ID: <13657.patch.2ed2cdcf09d6@nixpkgs.nixlore.dev>
In-Reply-To: <13657@nixpkgs.nixlore.dev>
References: <13657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13657/commits/2ed2cdcf09d60cc657a9d3f358b50a93abcb824d
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libconfig/default.nix b/pkgs/development/libraries/libconfig/default.nix
index d6c238ff1793..ff9cd25293aa 100644
--- a/pkgs/development/libraries/libconfig/default.nix
+++ b/pkgs/development/libraries/libconfig/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "libconfig-${version}";
-  version = "1.4.9";
+  version = "1.5";
 
   src = fetchurl {
     url = "http://www.hyperrealm.com/libconfig/${name}.tar.gz";
-    sha256 = "0h9h8xjd36lky2r8jyc6hw085xwpslf0x6wyjvi960g6aa99gj09";
+    sha256 = "e31daa390d8e4461c8830512fe2e13ba1a3d6a02a2305a02429eec61e68703f6";
   };
 
   meta = with stdenv.lib; {
