From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-crypto: 5.2.0 -> 5.3.0
Date: Thu, 17 Dec 2026 00:22:59 +0000
Message-ID: <603461.patch.0dce3fbae794@nixpkgs.nixlore.dev>
In-Reply-To: <603461@nixpkgs.nixlore.dev>
References: <603461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603461/commits/0dce3fbae794257747959a1868f23a933a5c048b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
