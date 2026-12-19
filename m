From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cppcheck: 2.22.0 -> 2.23.0
Date: Sat, 19 Dec 2026 02:09:54 +0000
Message-ID: <604480.patch.597943089b40@nixpkgs.nixlore.dev>
In-Reply-To: <604480@nixpkgs.nixlore.dev>
References: <604480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604480/commits/597943089b40239e095a5ea0fd444d0f26367fa0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28eea0f45afdecf6c1a185408b7d547a1114d4ca)
---
 pkgs/by-name/cp/cppcheck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index 7bbc88bff597..a112ccfec98e 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cppcheck";
-  version = "2.22.0";
+  version = "2.23.0";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cppcheck-opensource";
     repo = "cppcheck";
     tag = finalAttrs.version;
-    hash = "sha256-HbrNBDxo3/b4h6BeBD9gohI4PB4xeosy9Y0Y3uB4J2g=";
+    hash = "sha256-vtOMnEoigpxzDjoUyYrla9hpLdCpbZuMfVObm969O9g=";
   };
 
   nativeBuildInputs = [
