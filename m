From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-system: 1.9.0 -> 1.9.1
Date: Mon, 21 Dec 2026 11:16:02 +0000
Message-ID: <605448.patch.135065b085ba@nixpkgs.nixlore.dev>
In-Reply-To: <605448@nixpkgs.nixlore.dev>
References: <605448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605448/commits/135065b085ba52469b6655bb987408ba7c72e717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swift-system/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
index 0a22ab83e277..5ea48f017bd4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
@@ -18,7 +18,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-system";
-  version = "1.9.0";
+  version = "1.9.1";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-system";
     tag = finalAttrs.version;
-    hash = "sha256-ms3jDtQ0fYT1LQ/1KIx78wmn/FsnW7QviVlfltzlzj0=";
+    hash = "sha256-c0AHCN7Nj9C/j8ZBEMk4PMedBTkcqaZj1KZv6uRBAKQ=";
   };
 
   patches = [ ./patches/0001-gnu-install-dirs.patch ];
