From: "Julian K. Arni" <jkarni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade resourcet.
Date: Mon, 26 Jan 2015 04:04:18 +0000
Message-ID: <5976.patch.cee0e2a352ce@nixpkgs.nixlore.dev>
In-Reply-To: <5976@nixpkgs.nixlore.dev>
References: <5976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5976/commits/cee0e2a352cedbc6129bac4cfdd69f3a3e3c1bed
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

        Builds were failing due to an upper bound in the version we were using.
---
 pkgs/development/libraries/haskell/resourcet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/resourcet/default.nix b/pkgs/development/libraries/haskell/resourcet/default.nix
index 3d312a6809f2..2ee001b42253 100644
--- a/pkgs/development/libraries/haskell/resourcet/default.nix
+++ b/pkgs/development/libraries/haskell/resourcet/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "resourcet";
-  version = "1.1.3.1";
-  sha256 = "13g8vj9hc59q8n696j0w79k5bhp3mgs923y4d2cffnd0p7yd8r8x";
+  version = "1.1.3.3";
+  sha256 = "0ih5p1k0n3ylcv0yk5x7hjzbzhs67vxmng708g9vz7a24xs2m7w2";
   buildDepends = [
     exceptions liftedBase mmorph monadControl mtl transformers
     transformersBase
