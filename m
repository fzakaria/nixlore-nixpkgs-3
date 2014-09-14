From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Bumped version of sublime3
Date: Sun, 14 Sep 2014 19:15:12 +0000
Message-ID: <4083.patch.57f62dd2b444@nixpkgs.nixlore.dev>
In-Reply-To: <4083@nixpkgs.nixlore.dev>
References: <4083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4083/commits/57f62dd2b4445f8aa42e6b9e3a7507f7bbb9faaf
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/sublime3/default.nix b/pkgs/applications/editors/sublime3/default.nix
index 3bc815cc9548..1ef28e0acd1b 100644
--- a/pkgs/applications/editors/sublime3/default.nix
+++ b/pkgs/applications/editors/sublime3/default.nix
@@ -3,7 +3,7 @@
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 
 let
-  build = "3059";
+  build = "3065";
   libPath = stdenv.lib.makeLibraryPath [glib xlibs.libX11 gtk cairo pango];
 in let
   # package with just the binaries
@@ -15,13 +15,13 @@ in let
         fetchurl {
           name = "sublimetext-3.0.59.tar.bz2";
           url = "http://c758482.r82.cf2.rackcdn.com/sublime_text_3_build_${build}_x32.tar.bz2";
-          sha256 = "5ee7b42b5db057108e97b86fd408124fc3f7b56662b2851f59d91f8f0c288088";
+          sha256 = "e25f84fe0d0c02ce71274d334fd42ce6313adcd4ec1d588b165d25f5e93ad78d";
         }
       else
         fetchurl {
           name = "sublimetext-3.0.59.tar.bz2";
           url = "http://c758482.r82.cf2.rackcdn.com/sublime_text_3_build_${build}_x64.tar.bz2";
-          sha256 = "da3039687664d33a734cea0151b2291ece9c7f35e5b73df5b2b5eac28a20b972";
+          sha256 = "fe548e6d86d72cd7e90eee9d5396b590ae6e8f8b0dfc661d86c814214e60faea";
         };
 
     dontStrip = true;
