From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: remove myself (flosse) from the maintainers list
Date: Wed, 10 May 2017 09:17:19 +0000
Message-ID: <25669.patch.344f1ee374de@nixpkgs.nixlore.dev>
In-Reply-To: <25669@nixpkgs.nixlore.dev>
References: <25669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25669/commits/344f1ee374de13c466f1cc486fe41bfde30f0a3e
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/3.x.nix     | 2 +-
 pkgs/development/libraries/opencv/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 52afa08f0317..275c1cddab0f 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
     description = "Open Computer Vision Library with more than 500 algorithms";
     homepage = http://opencv.org/;
     license = stdenv.lib.licenses.bsd3;
-    maintainers = with stdenv.lib.maintainers; [viric flosse mdaiter];
+    maintainers = with stdenv.lib.maintainers; [viric mdaiter];
     platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
index 09220efbabc0..37b33c21a30a 100644
--- a/pkgs/development/libraries/opencv/default.nix
+++ b/pkgs/development/libraries/opencv/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     description = "Open Computer Vision Library with more than 500 algorithms";
     homepage = http://opencv.org/;
     license = licenses.bsd3;
-    maintainers = with maintainers; [ viric flosse ];
+    maintainers = with maintainers; [ viric ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
