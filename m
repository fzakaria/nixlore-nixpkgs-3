From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell-rest-gen: jailbreak
Date: Wed, 13 Aug 2014 11:49:53 +0000
Message-ID: <3561.patch.fc5c0ffc54e5@nixpkgs.nixlore.dev>
In-Reply-To: <3561@nixpkgs.nixlore.dev>
References: <3561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3561/commits/fc5c0ffc54e5cf7b27f4e2a376a2312e932da6bd
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/rest-gen/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/rest-gen/default.nix b/pkgs/development/libraries/haskell/rest-gen/default.nix
index fb27f40cc2b2..afa2f612c014 100644
--- a/pkgs/development/libraries/haskell/rest-gen/default.nix
+++ b/pkgs/development/libraries/haskell/rest-gen/default.nix
@@ -20,6 +20,7 @@ cabal.mkDerivation (self: {
   testDepends = [
     haskellSrcExts HUnit restCore testFramework testFrameworkHunit
   ];
+  jailbreak = true;
   meta = {
     description = "Documentation and client generation from rest definition";
     license = self.stdenv.lib.licenses.bsd3;
