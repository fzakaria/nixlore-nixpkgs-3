From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-collections: 1.7.6 -> 1.7.8
Date: Wed, 30 Dec 2026 14:41:28 +0000
Message-ID: <609459.patch.cc896300fe08@nixpkgs.nixlore.dev>
In-Reply-To: <609459@nixpkgs.nixlore.dev>
References: <609459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609459/commits/cc896300fe087abae28a3a4b9b56b93f3b4ef73f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21c737bd0a813ad0cea7db41a179aedcfaf68961)
---
 .../compilers/swift/by-name/sw/swift-collections/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
index 9f13abf0adb4..960c435b4bd4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-collections/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-collections";
-  version = "1.7.6";
+  version = "1.7.8";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-collections";
     tag = finalAttrs.version;
-    hash = "sha256-uqToq9UXZn9no3JaWuF3/ouClG1r0f02mFnayWdqk0Y=";
+    hash = "sha256-Hp+lMkL3mpLLBtvNNmRcR+cgQnqxe5ajyJOHFIhh5qo=";
   };
 
   postPatch = ''
