From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] gnucash: 5.17 -> 5.18
Date: Thu, 24 Dec 2026 09:41:42 +0000
Message-ID: <606832.patch.fd0fe73eda8e@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/fd0fe73eda8e2567958ef67465b64101760f7e7d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da94252a3e5ae4bdb8bb3dadf07b1e30355fc3eb)
---
 pkgs/by-name/gn/gnucash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 69f15c28097f..2556ca495e89 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -37,12 +37,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnucash";
-  version = "5.17";
+  version = "5.18";
 
   # raw source code doesn't work out of box; fetchFromGitHub not usable
   src = fetchurl {
     url = "https://github.com/Gnucash/gnucash/releases/download/${finalAttrs.version}/gnucash-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-PRioj1uCMPAeBMLS1zv5Xn3NO/jYzub/pUuyTe5YuF8=";
+    hash = "sha256-zsGU7VEq6b4D88ul5/dnpOZ7QzNvtphXEj+hTwmZTvU=";
   };
 
   nativeBuildInputs = [
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
         owner = "Gnucash";
         repo = "gnucash-docs";
         tag = finalAttrs.version;
-        hash = "sha256-vCuulyhAk64QYdD3ceCESFNTpHm4Y4K6RxB9fh6ZXf0=";
+        hash = "sha256-oaRxDga5QQifDMfDuPxJ1W9Dx3XCea8eirA4xIwpJWE=";
       };
 
       nativeBuildInputs = [ cmake ];
