From: "Simon Hengel" <sol@typeful.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update haskell-aeson-qq to version 0.7.2
Date: Mon, 16 Jun 2014 11:19:06 +0000
Message-ID: <2967.patch.78c0b2fca679@nixpkgs.nixlore.dev>
In-Reply-To: <2967@nixpkgs.nixlore.dev>
References: <2967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2967/commits/78c0b2fca67989ee51cbd659584c2dfc5ac1afc8
X-GitHub-Login: sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/aeson-qq/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/aeson-qq/default.nix b/pkgs/development/libraries/haskell/aeson-qq/default.nix
index 36cb42d0b7fc..04156f656b6d 100644
--- a/pkgs/development/libraries/haskell/aeson-qq/default.nix
+++ b/pkgs/development/libraries/haskell/aeson-qq/default.nix
@@ -2,10 +2,10 @@
 
 cabal.mkDerivation (self: {
   pname = "aeson-qq";
-  version = "0.7.1";
-  sha256 = "1b2ham1h6mlm49ax9k2agf8yymbgkk094nq2apn703i2d9v00im6";
+  version = "0.7.2";
+  sha256 = "1h4agwl8kr6qpy4775pxmaizhlzbwjqb23pxn2vvz9wbm2vnixwk";
   buildDepends = [ aeson haskellSrcMeta parsec text vector ];
-  testDepends = [ aeson hspec ];
+  testDepends = [ aeson haskellSrcMeta hspec parsec text vector ];
   meta = {
     homepage = "http://github.com/zalora/aeson-qq";
     description = "JSON quasiquoter for Haskell";
