From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix license
Date: Wed, 09 Dec 2015 08:53:07 +0000
Message-ID: <11570.patch.b3d4dbfb016d@nixpkgs.nixlore.dev>
In-Reply-To: <11570@nixpkgs.nixlore.dev>
References: <11570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11570/commits/b3d4dbfb016d0bff413b7ab06e0f35b98d49a218
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/droid/sans-mono.nix | 2 +-
 pkgs/data/fonts/droid/sans.nix      | 2 +-
 pkgs/data/fonts/droid/serif.nix     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/droid/sans-mono.nix b/pkgs/data/fonts/droid/sans-mono.nix
index 9c45c8053f23..bdac95ea6d8b 100644
--- a/pkgs/data/fonts/droid/sans-mono.nix
+++ b/pkgs/data/fonts/droid/sans-mono.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
       http://www.fontsquirrel.com/fonts/list/foundry/google-android
       http://www.droidfonts.com/droidfonts
     ];
-    license = stdenv.lib.licenses.asf20;
+    license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
     maintainers = [];
   };
diff --git a/pkgs/data/fonts/droid/sans.nix b/pkgs/data/fonts/droid/sans.nix
index 99ad26040353..db2eef473ece 100644
--- a/pkgs/data/fonts/droid/sans.nix
+++ b/pkgs/data/fonts/droid/sans.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
       http://www.fontsquirrel.com/fonts/list/foundry/google-android
       http://www.droidfonts.com/droidfonts
     ];
-    license = stdenv.lib.licenses.asf20;
+    license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
     maintainers = [];
   };
diff --git a/pkgs/data/fonts/droid/serif.nix b/pkgs/data/fonts/droid/serif.nix
index 7a33c7a2178e..29f2cf64ae53 100644
--- a/pkgs/data/fonts/droid/serif.nix
+++ b/pkgs/data/fonts/droid/serif.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
       http://www.fontsquirrel.com/fonts/list/foundry/google-android
       http://www.droidfonts.com/droidfonts
     ];
-    license = stdenv.lib.licenses.asf20;
+    license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
     maintainers = [];
   };
