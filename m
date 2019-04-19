From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] phpPackages: add prefix 'php-' to packages
Date: Fri, 19 Apr 2019 19:40:40 +0000
Message-ID: <59904.patch.18eb22d85a84@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904/commits/18eb22d85a84ee2ace63e7207465ce3e94fe61c1
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 4bb28ac907c0..39faac3328b3 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -41,7 +41,7 @@ let
 
   box = pkgs.stdenv.mkDerivation rec {
     version = "2.7.5";
-    pname = "box";
+    pname = "php-box";
 
     src = pkgs.fetchurl {
       url = "https://github.com/box-project/box2/releases/download/${version}/box-${version}.phar";
@@ -68,7 +68,7 @@ let
 
   composer = pkgs.stdenv.mkDerivation rec {
     version = "1.8.5";
-    pname = "composer";
+    pname = "php-composer";
 
     src = pkgs.fetchurl {
       url = "https://getcomposer.org/download/${version}/composer.phar";
@@ -288,7 +288,7 @@ let
 
   phpcbf = pkgs.stdenv.mkDerivation rec {
     version = "3.4.2";
-    pname = "phpcbf";
+    pname = "php-phpcbf";
 
     src = pkgs.fetchurl {
       url = "https://github.com/squizlabs/PHP_CodeSniffer/releases/download/${version}/phpcbf.phar";
@@ -315,7 +315,7 @@ let
 
   phpcs = pkgs.stdenv.mkDerivation rec {
     version = "3.4.2";
-    pname = "phpcs";
+    pname = "php-phpcs";
 
     src = pkgs.fetchurl {
       url = "https://github.com/squizlabs/PHP_CodeSniffer/releases/download/${version}/phpcs.phar";
