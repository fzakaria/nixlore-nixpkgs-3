From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] assimp: 6.0.5 -> 6.0.6
Date: Thu, 24 Dec 2026 09:42:23 +0000
Message-ID: <606832.patch.6a665f066482@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6a665f06648258e08956935af056645c01bcb2c1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094223.W3RDoiO4xQO2jqfjAZzEfM7STAs22Swc89y_5p0Hk5Y@z>

(cherry picked from commit 11d131d950f3239d3a271a22af40903bdfabcb9f)
---
 pkgs/by-name/as/assimp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
index b703276b365d..cafb317c8aa6 100644
--- a/pkgs/by-name/as/assimp/package.nix
+++ b/pkgs/by-name/as/assimp/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "assimp";
-  version = "6.0.5";
+  version = "6.0.6";
   outputs = [
     "out"
     "lib"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "assimp";
     repo = "assimp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QWBi1pl5C76UtPhB6SmFipm9oEdnfhELMT3MqfV6oxg=";
+    hash = "sha256-p0f+deb5ba96k3iNlPE6M8i97xHIvEWeufWQ3qJ54pQ=";
   };
 
   # assimp vendors many libraries that we have available in Nixpkgs, and offers no good way of pulling them from non-vendored sources.
