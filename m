From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zimg: 2.1.2 -> 2.1.3
Date: Mon, 31 Oct 2016 21:10:18 +0000
Message-ID: <20029.patch.29fc07542c89@nixpkgs.nixlore.dev>
In-Reply-To: <20029@nixpkgs.nixlore.dev>
References: <20029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20029/commits/29fc07542c893803a160590df0eca79240c709cf
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
index 16a05607da38..e9a0dccd30a9 100644
--- a/pkgs/applications/graphics/imv/default.nix
+++ b/pkgs/applications/graphics/imv/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "imv-${version}";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchgit {
     url = "https://github.com/eXeC64/imv.git";
-    rev = "3e6402456b00e29f659baf26ced10f3d7205cf63";
-    sha256 = "0fhc944g7b61jrkd4wn1piq6dkpabsbxpm80pifx9dqmj16sf0pf";
+    rev = "e59d0e9e120f1dbde9ab068748a190e93978e5b7";
+    sha256 = "0j48dk1bcbh5541522qkn487637wcx104zckrnxa5g3nirfqa7r7";
   };
 
   buildInputs = [ SDL2 SDL2_ttf freeimage fontconfig ];
