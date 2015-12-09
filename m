From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix license
Date: Wed, 09 Dec 2015 08:52:41 +0000
Message-ID: <11569.patch.bfeb20c06574@nixpkgs.nixlore.dev>
In-Reply-To: <11569@nixpkgs.nixlore.dev>
References: <11569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11569/commits/bfeb20c06574ff475c238265ebdf12cf44c879a7
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/roboto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/roboto/default.nix b/pkgs/data/fonts/roboto/default.nix
index 57e4a9b2bc0a..386073d5512a 100644
--- a/pkgs/data/fonts/roboto/default.nix
+++ b/pkgs/data/fonts/roboto/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "Roboto is a neo-grotesque sans-serif typeface family developed 
     by Google as the system font for its mobile operating system Android.";
     homepage = https://www.google.com/design/spec/resources/roboto-noto-fonts.html;
-    license = stdenv.lib.licenses.asf20;
+    license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
     maintainers = [];
   };
