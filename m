From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/92] swiftPackages.swift-asn1: 1.7.5 -> 1.8.1
Date: Fri, 18 Dec 2026 20:43:04 +0000
Message-ID: <604396.patch.d96b7572ab7c@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/d96b7572ab7cb8e2a537b60faef8e3afd40cc4b4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c74f89195efc4acb88edf84348662b253e14ac40)
---
 .../compilers/swift/by-name/sw/swift-asn1/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
index 8888d02645b4..feaa55123a77 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/package.nix
@@ -18,7 +18,7 @@ in
 # Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-asn1";
-  version = "1.7.5";
+  version = "1.8.1";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-asn1";
     tag = finalAttrs.version;
-    hash = "sha256-zSCZMP7uJq4M1IuM+lzUmyXHtBQms2UoaeWIUgnbVLA=";
+    hash = "sha256-589+h9CDOWTqLkyyHV9rwWS0wrXxPc41VC01MTu+lOw=";
   };
 
   postPatch = ''
