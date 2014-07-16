From: =?utf-8?q?S=C3=B6nke_Hahn?= <soenkehahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update haskell-taggy-lens to version 0.1.2
Date: Wed, 16 Jul 2014 06:39:54 +0000
Message-ID: <3297.patch.5d28cd9b183e@nixpkgs.nixlore.dev>
In-Reply-To: <3297@nixpkgs.nixlore.dev>
References: <3297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3297/commits/5d28cd9b183e265ef488a801df9f7bc763f9e647
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/taggy-lens/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/taggy-lens/default.nix b/pkgs/development/libraries/haskell/taggy-lens/default.nix
index 142d88c07076..fe8344ba73de 100644
--- a/pkgs/development/libraries/haskell/taggy-lens/default.nix
+++ b/pkgs/development/libraries/haskell/taggy-lens/default.nix
@@ -4,8 +4,8 @@
 
 cabal.mkDerivation (self: {
   pname = "taggy-lens";
-  version = "0.1.1";
-  sha256 = "1c4xp8h47vxcy6lvldb73185z26fmgsjakml9b3zjnlfjihgl6kz";
+  version = "0.1.2";
+  sha256 = "05m2c9q0rz4y0zz6n3dqf0hhzfvk0mp1692jxykg86c802d7pkib";
   buildDepends = [ lens taggy text unorderedContainers ];
   testDepends = [
     doctest hspec lens taggy text unorderedContainers
