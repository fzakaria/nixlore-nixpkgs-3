From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages: add prefix 'php-' to packages
Date: Tue, 23 Apr 2019 17:04:00 +0000
Message-ID: <60099.patch.fa069728716a@nixpkgs.nixlore.dev>
In-Reply-To: <60099@nixpkgs.nixlore.dev>
References: <60099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60099/commits/fa069728716a2f7490456cfa446062013ed1cb2f
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 39faac3328b3..ce647a8d5682 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -342,7 +342,7 @@ let
 
   phpstan = pkgs.stdenv.mkDerivation rec {
     version = "0.11.5";
-    pname = "phpstan";
+    pname = "php-phpstan";
 
     src = pkgs.fetchurl {
       url = "https://github.com/phpstan/phpstan/releases/download/${version}/phpstan.phar";
@@ -376,7 +376,7 @@ let
 
   psysh = pkgs.stdenv.mkDerivation rec {
     version = "0.9.9";
-    pname = "psysh";
+    pname = "php-psysh";
 
     src = pkgs.fetchurl {
       url = "https://github.com/bobthecow/psysh/releases/download/v${version}/psysh-v${version}.tar.gz";
