From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-certificates: 1.23.0 -> 1.23.1
Date: Tue, 29 Dec 2026 05:54:35 +0000
Message-ID: <608817.patch.6efab17a545a@nixpkgs.nixlore.dev>
In-Reply-To: <608817@nixpkgs.nixlore.dev>
References: <608817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608817/commits/6efab17a545a46847d1b0756aa6843eabbc08464
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-certificates/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
index 923c6715bcad..44a98cc7e341 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/package.nix
@@ -19,7 +19,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-certificates";
-  version = "1.23.0";
+  version = "1.23.1";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-certificates";
     tag = finalAttrs.version;
-    hash = "sha256-F5FeJ7BRvCTeVL76eXNiWyOABVuvfSY2LMQNOsmkrGg=";
+    hash = "sha256-Rh66D9fy6O8uIx/cwNW406G6y+7++tYGiOi14uAmoR0=";
   };
 
   postPatch = ''
