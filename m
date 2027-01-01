From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomlplusplus: 3.5.2 -> 3.5.3
Date: Fri, 01 Jan 2027 12:59:17 +0000
Message-ID: <610139.patch.fe1047a00a42@nixpkgs.nixlore.dev>
In-Reply-To: <610139@nixpkgs.nixlore.dev>
References: <610139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610139/commits/fe1047a00a4277395e97bf2bd56efdd862dbb455
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marzer/tomlplusplus/releases/tag/v3.5.3

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/to/tomlplusplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 0eeba42f6269..ddc13ad4f088 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomlplusplus";
-  version = "3.5.2";
+  version = "3.5.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marzer";
     repo = "tomlplusplus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O5eOGY/UlZHyWF4uhzRQIKcs7R9INmhxZ96hIfnnP1k=";
+    hash = "sha256-kGHGDiYEHq9CmekZv8XniIR91yOwiNUXk3Ag10VDSLk=";
   };
 
   nativeBuildInputs = [
