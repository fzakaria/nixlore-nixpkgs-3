From: "ahiaao" <ahiaao@waifu.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnulib: 20190811 -> 20200222
Date: Sat, 22 Feb 2020 22:45:46 +0000
Message-ID: <80840.patch.dd5b624a39fb@nixpkgs.nixlore.dev>
In-Reply-To: <80840@nixpkgs.nixlore.dev>
References: <80840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80840/commits/dd5b624a39fbab6328ec9c7723dae64d728f46db
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version includes updated files for using gettext version 0.20
instead of 0.19
---
 pkgs/development/tools/gnulib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
index 316c38706d3d..9a7bf1c26b13 100644
--- a/pkgs/development/tools/gnulib/default.nix
+++ b/pkgs/development/tools/gnulib/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation {
   pname = "gnulib";
-  version = "20190811";
+  version = "20200222";
 
   src = fetchgit {
     url = https://git.savannah.gnu.org/r/gnulib.git;
-    rev = "6430babe47ece6953cf18ef07c1d8642c8588e89";
-    sha256 = "14kgykbjly03dlb25sllcfcrpk7zkypa449gr3zbqv4rhpmnzizg";
+    rev = "d571f0dca66b9347251d78b4c9085fefb78eddb3";
+    sha256 = "06mn7cwhq3k1jg49gqnv1sf248mji05h0fjhnrzrfhp9n7p26axp";
   };
 
   dontFixup = true;
