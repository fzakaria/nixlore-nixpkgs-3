From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ty: 1.4.0 -> 1.5.0
Date: Thu, 17 Dec 2026 17:19:38 +0000
Message-ID: <603847.patch.c80292200585@nixpkgs.nixlore.dev>
In-Reply-To: <603847@nixpkgs.nixlore.dev>
References: <603847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603847/commits/c80292200585139e0218fbe1f41ac5853b917b14
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/ty/releases/tag/1.5.0
Diff: https://github.com/astral-sh/ty/compare/1.4.0...1.5.0
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 2ccc313eedde..a5a30fea102a 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "1.4.0";
+  version = "1.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-WVDjmwGIP687xPA2a93CEQUwJ+sOxjdjRU+vgmMzbdU=";
+    hash = "sha256-AO1BllUxgysYiKu/bwXdUQkSE8KJIP9ePX83lYKyd88=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-MVoTnZ84qyeQHFQ/vECP1yZ8GPzVGQ4QOT7MFxVe3cU=";
+  cargoHash = "sha256-ptI4egyxInMaCNOACk3RtYaDvWOYfpXJIWYxDvw4Af8=";
 
   nativeBuildInputs = [
     installShellFiles
