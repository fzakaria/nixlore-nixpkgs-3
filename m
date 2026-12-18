From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/92] swiftPackages.swift-crypto: 5.2.0 -> 5.3.0
Date: Fri, 18 Dec 2026 20:43:05 +0000
Message-ID: <604396.patch.b93b2a91e766@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/b93b2a91e766ca198e51a85283d3e6fe5cdd5e21
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0dce3fbae794257747959a1868f23a933a5c048b)
---
 .../compilers/swift/by-name/sw/swift-crypto/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
index 818bdf9dcb16..88332407ae7f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
@@ -20,7 +20,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-crypto";
-  version = "5.2.0";
+  version = "5.3.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-crypto";
     tag = finalAttrs.version;
-    hash = "sha256-6uA1VeapQMeIve7dDmcdFoYR0alGAKCDOb8ldQyDVu4=";
+    hash = "sha256-ad1TWBNFLj8zMJAhGqbclz7RrLn1OrV7CAnJHYJ0e9A=";
   };
 
   patches = [
