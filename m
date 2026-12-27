From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] at-spi2-core: 2.62.1 -> 2.62.2
Date: Sun, 27 Dec 2026 22:26:42 +0000
Message-ID: <608247.patch.7cc801533074@nixpkgs.nixlore.dev>
In-Reply-To: <608247@nixpkgs.nixlore.dev>
References: <608247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608247/commits/7cc80153307445d6516c51265ae17c5cc61cd6ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/at-spi2-core/-/compare/2.62.1...2.62.2

(cherry picked from commit 8c2d82f84d06874bf6726df0f7b50af9315ab4d5)
---
 pkgs/by-name/at/at-spi2-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index b8807eedbe80..489cd3e954e7 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "at-spi2-core";
-  version = "2.62.1";
+  version = "2.62.2";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/at-spi2-core/${lib.versions.majorMinor finalAttrs.version}/at-spi2-core-${finalAttrs.version}.tar.xz";
-    hash = "sha256-zKa2qG5DidibNwKIdhziOF3ezrEMRBLaeGibwwyIry0=";
+    hash = "sha256-fOgYIN34c7jZMBd+B5D3MPYNItjgrO6bqPddggJZjeM=";
   };
 
   nativeBuildInputs = [
