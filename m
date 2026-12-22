From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomlplusplus: 3.5.1 -> 3.5.2
Date: Tue, 22 Dec 2026 15:36:16 +0000
Message-ID: <606010.patch.578e8f339a4d@nixpkgs.nixlore.dev>
In-Reply-To: <606010@nixpkgs.nixlore.dev>
References: <606010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606010/commits/578e8f339a4d46a1de95e73032ae1cb3ecf46d7f
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marzer/tomlplusplus/releases/tag/v3.5.2

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/to/tomlplusplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 8ee0352488db..0eeba42f6269 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomlplusplus";
-  version = "3.5.1";
+  version = "3.5.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marzer";
     repo = "tomlplusplus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I10kkBxE5h052ZN2MfZVguk23XCxO/vQCeDkEXAcpto=";
+    hash = "sha256-O5eOGY/UlZHyWF4uhzRQIKcs7R9INmhxZ96hIfnnP1k=";
   };
 
   nativeBuildInputs = [
