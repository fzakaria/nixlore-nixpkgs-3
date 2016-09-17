From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cscope: 15.8a -> 15.8b
Date: Sat, 17 Sep 2016 01:48:04 +0000
Message-ID: <18684.patch.d86e9159b0f5@nixpkgs.nixlore.dev>
In-Reply-To: <18684@nixpkgs.nixlore.dev>
References: <18684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18684/commits/d86e9159b0f5e776c5d70e7ade88bbc6ca72229c
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/cscope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/cscope/default.nix b/pkgs/development/tools/misc/cscope/default.nix
index acd00e89669d..4f34afa5a53b 100644
--- a/pkgs/development/tools/misc/cscope/default.nix
+++ b/pkgs/development/tools/misc/cscope/default.nix
@@ -3,11 +3,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "cscope-15.8a";
+  name = "cscope-15.8b";
 
   src = fetchurl {
     url = "mirror://sourceforge/cscope/${name}.tar.gz";
-    sha256 = "07jdhxvp3dv7acvp0pwsdab1g2ncxjlcf838lj7vxgjs1p26lwzb";
+    sha256 = "1byk29rcpyygrnr03h5j3y8j0aqxldd9dr5ihi9q982sy28x12a8";
   };
 
   configureFlags = "--with-ncurses=${ncurses.dev}";
