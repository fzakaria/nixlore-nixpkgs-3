From: "tomberek" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 94/95] remove websockets changes
Date: Thu, 26 Jun 2014 01:46:04 +0000
Message-ID: <3085.patch.43bc4e48d0b6@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/43bc4e48d0b6426a472e96dbf5bc2e75c77f56bc
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/websockets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/websockets/default.nix b/pkgs/development/libraries/haskell/websockets/default.nix
index c9811231337b..2ec9847e8ef6 100644
--- a/pkgs/development/libraries/haskell/websockets/default.nix
+++ b/pkgs/development/libraries/haskell/websockets/default.nix
@@ -1,4 +1,4 @@
-{ cabal, attoparsec_0_11_3_4, base64Bytestring, binary, blazeBuilder
+{ cabal, attoparsec, base64Bytestring, binary, blazeBuilder
 , caseInsensitive, entropy, HUnit, ioStreams, mtl, network
 , QuickCheck, random, SHA, testFramework, testFrameworkHunit
 , testFrameworkQuickcheck2, text
@@ -9,11 +9,11 @@ cabal.mkDerivation (self: {
   version = "0.8.2.4";
   sha256 = "09mq04vhi53isj8z5930ibyai7bv634lnmhl4xl2d3fzz2afvff0";
   buildDepends = [
-    attoparsec_0_11_3_4 base64Bytestring binary blazeBuilder caseInsensitive
+    attoparsec base64Bytestring binary blazeBuilder caseInsensitive
     entropy ioStreams mtl network random SHA text
   ];
   testDepends = [
-    attoparsec_0_11_3_4 base64Bytestring binary blazeBuilder caseInsensitive
+    attoparsec base64Bytestring binary blazeBuilder caseInsensitive
     entropy HUnit ioStreams mtl network QuickCheck random SHA
     testFramework testFrameworkHunit testFrameworkQuickcheck2 text
   ];
