From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assimp: 6.0.5 -> 6.0.6
Date: Mon, 14 Dec 2026 06:26:06 +0000
Message-ID: <602209.patch.fbedd46b67ec@nixpkgs.nixlore.dev>
In-Reply-To: <602209@nixpkgs.nixlore.dev>
References: <602209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602209/commits/fbedd46b67eca9bb3e625c95a8e0fc3c4111f3ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11d131d950f3239d3a271a22af40903bdfabcb9f)
---
 pkgs/by-name/as/assimp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
index 24769c4a231c..204eba86e0fb 100644
--- a/pkgs/by-name/as/assimp/package.nix
+++ b/pkgs/by-name/as/assimp/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "assimp";
-  version = "6.0.5";
+  version = "6.0.6";
   outputs = [
     "out"
     "lib"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "assimp";
     repo = "assimp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QWBi1pl5C76UtPhB6SmFipm9oEdnfhELMT3MqfV6oxg=";
+    hash = "sha256-p0f+deb5ba96k3iNlPE6M8i97xHIvEWeufWQ3qJ54pQ=";
   };
 
   postPatch = ''
