From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-crypto: 5.3.0 -> 5.4.0
Date: Wed, 30 Dec 2026 14:54:08 +0000
Message-ID: <609462.patch.f5de709632b3@nixpkgs.nixlore.dev>
In-Reply-To: <609462@nixpkgs.nixlore.dev>
References: <609462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609462/commits/f5de709632b3e93abd0c2485800ec30dbde09f7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62c3d878200324506b9639761133a4aad599d22d)
---
 .../compilers/swift/by-name/sw/swift-crypto/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
index 88332407ae7f..067657623ff9 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-crypto/package.nix
@@ -20,7 +20,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-crypto";
-  version = "5.3.0";
+  version = "5.4.0";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-crypto";
     tag = finalAttrs.version;
-    hash = "sha256-ad1TWBNFLj8zMJAhGqbclz7RrLn1OrV7CAnJHYJ0e9A=";
+    hash = "sha256-lQl8eHt5hJyGo+jrwVBGFInLAcSTuPLsmNX9LcL4t8o=";
   };
 
   patches = [
