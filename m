From: =?utf-8?q?S=C3=B6nke_Hahn?= <soenkehahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell-wai: update to 3.0.0.2
Date: Thu, 19 Jun 2014 07:42:44 +0000
Message-ID: <3011.patch.b39ade4ba5c8@nixpkgs.nixlore.dev>
In-Reply-To: <3011@nixpkgs.nixlore.dev>
References: <3011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3011/commits/b39ade4ba5c883009fe8544385bfcd374594a58c
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/wai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/wai/default.nix b/pkgs/development/libraries/haskell/wai/default.nix
index 50ded58f44d8..887b004b93ab 100644
--- a/pkgs/development/libraries/haskell/wai/default.nix
+++ b/pkgs/development/libraries/haskell/wai/default.nix
@@ -2,8 +2,8 @@
 
 cabal.mkDerivation (self: {
   pname = "wai";
-  version = "3.0.0.1";
-  sha256 = "1f8alq4lygjdb4pzb7xm6jml3dviygk18siwfwb751va3j2fmi0v";
+  version = "3.0.0.2";
+  sha256 = "1zmpalgck8jns45wnlarw26kfw45ml0cp82kdqqpbckscxnr04r1";
   buildDepends = [ blazeBuilder httpTypes network text vault ];
   testDepends = [ blazeBuilder hspec ];
   meta = {
