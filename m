From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed license
Date: Thu, 07 Aug 2014 08:44:31 +0000
Message-ID: <3483.patch.85145ab6669b@nixpkgs.nixlore.dev>
In-Reply-To: <3483@nixpkgs.nixlore.dev>
References: <3483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3483/commits/85145ab6669b6be7bc4a9b5db87d8d28d46abe13
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/xorshift/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/xorshift/default.nix b/pkgs/development/libraries/haskell/xorshift/default.nix
index 7fe91aad0e70..2da08ced4ebd 100644
--- a/pkgs/development/libraries/haskell/xorshift/default.nix
+++ b/pkgs/development/libraries/haskell/xorshift/default.nix
@@ -9,7 +9,7 @@ cabal.mkDerivation (self: {
   buildDepends = [ random time ];
   meta = {
     description = "Haskell implementation of the xorshift random generator";
-    license = "LGPL";
+    license = self.stdenv.lib.licenses.lgpl2;
     platforms = self.ghc.meta.platforms;
   };
 })
