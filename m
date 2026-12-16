From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: 1.1.24 -> 1.1.26
Date: Wed, 16 Dec 2026 08:53:19 +0000
Message-ID: <603110.patch.feb5526471ae@nixpkgs.nixlore.dev>
In-Reply-To: <603110@nixpkgs.nixlore.dev>
References: <603110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603110/commits/feb5526471ae13f5aac2da1c36ba22975d70f2b7
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexsJones/llmfit/compare/v1.1.24...v1.1.26

Changelog: https://github.com/AlexsJones/llmfit/blob/v1.1.26/CHANGELOG.md
---
 pkgs/by-name/ll/llmfit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 686df0ee9a94..09f16225ee9f 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
-  version = "1.1.24";
+  version = "1.1.26";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AlexsJones";
     repo = "llmfit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EPubx7hTL5rHTWyE5irzDB/pm0s3Hq761vKzB+3c748=";
+    hash = "sha256-KCoqr3N912EFLCQ5b4U79M30Qx1InW3cdG4u2cXBmT4=";
   };
 
-  cargoHash = "sha256-FKgYkwr+bbhNKXTDCWE4tebnmZOj6QnUvNW4CC7bLiE=";
+  cargoHash = "sha256-a3K78oCiPApVwLpybqN9nq5s2o7ywMAGWP6XtGChk5M=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
