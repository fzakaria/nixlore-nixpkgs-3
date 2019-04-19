From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] phpPackages.composer: 1.8.4 -> 1.8.5
Date: Fri, 19 Apr 2019 19:40:32 +0000
Message-ID: <59904.patch.be4a5793f543@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904/commits/be4a5793f543348efecb3195e36aabe4ed7d061b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index aac755a8f4d0..06ee6fd686a8 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -67,12 +67,12 @@ let
   };
 
   composer = pkgs.stdenv.mkDerivation rec {
-    version = "1.8.4";
+    version = "1.8.5";
     pname = "composer";
 
     src = pkgs.fetchurl {
       url = "https://getcomposer.org/download/${version}/composer.phar";
-      sha256 = "12h5vqwhklxvwrplggzjl21n6kb972pwkj9ivmn2vbxyixn848hp";
+      sha256 = "05qfgh2dz8pjf47ndyhkicqbnqzwypk90cczd4c6d8jl9gbiqk2f";
     };
 
     unpackPhase = ":";
