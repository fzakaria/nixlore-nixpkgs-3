From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.image: 2.20.1 -> 2.20.2
Date: Tue, 15 Dec 2026 18:54:58 +0000
Message-ID: <602907.patch.6eb48a5e26e6@nixpkgs.nixlore.dev>
In-Reply-To: <602907@nixpkgs.nixlore.dev>
References: <602907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602907/commits/6eb48a5e26e65cd7b498b9d3350e4b4225b59963
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/image/default.nix b/pkgs/development/octave-modules/image/default.nix
index 0295dd5eb697..3f7120dc1e1d 100644
--- a/pkgs/development/octave-modules/image/default.nix
+++ b/pkgs/development/octave-modules/image/default.nix
@@ -9,11 +9,11 @@
 
 buildOctavePackage rec {
   pname = "image";
-  version = "2.20.1";
+  version = "2.20.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    hash = "sha256-tLaGXn9l7lucJUppEovxDpOzi8J/W8W5c/7zACF/xyU=";
+    hash = "sha256-13s1Jst58kfKU+On98r7ntg7bVlYs4gzFSSb2vh7WVE=";
   };
 
   nativeOctavePkgTestInputs = [
