From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: 1.1.23 -> 1.1.24
Date: Mon, 14 Dec 2026 08:53:02 +0000
Message-ID: <602241.patch.2d96933f2dc4@nixpkgs.nixlore.dev>
In-Reply-To: <602241@nixpkgs.nixlore.dev>
References: <602241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602241/commits/2d96933f2dc463863f3c6be1f51522e41189246a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexsJones/llmfit/compare/v1.1.23...v1.1.24

Changelog: https://github.com/AlexsJones/llmfit/blob/v1.1.24/CHANGELOG.md
---
 pkgs/by-name/ll/llmfit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 4c3a5c57a61b..686df0ee9a94 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
-  version = "1.1.23";
+  version = "1.1.24";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AlexsJones";
     repo = "llmfit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5+QpIHVFIPMwdCxjNRA5obRyruQAczAGNN3gZCc9dvk=";
+    hash = "sha256-EPubx7hTL5rHTWyE5irzDB/pm0s3Hq761vKzB+3c748=";
   };
 
-  cargoHash = "sha256-d5DZyZLl24vBJwiu5rvEG7S39KKkUoo2Vuub1j7tPTo=";
+  cargoHash = "sha256-FKgYkwr+bbhNKXTDCWE4tebnmZOj6QnUvNW4CC7bLiE=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
