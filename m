From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/49] ty: 1.3.0 -> 1.4.0
Date: Mon, 14 Dec 2026 21:11:00 +0000
Message-ID: <602490.patch.41088406e934@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/41088406e9347ad17a7d85b122df3c7ce4aa2b64
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211100.8vanAVsK-wWduCRfscEA0Y4qqT53cfOHbMldP5YHe1M@z>

Changelog: https://github.com/astral-sh/ty/releases/tag/1.4.0
Diff: https://github.com/astral-sh/ty/compare/1.3.0...1.4.0
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 643618c9036f..2ccc313eedde 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "1.3.0";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-hCUt4DM81wUYFnNItYPqRJ2S94hp2W1tLl+fY/e8Rnc=";
+    hash = "sha256-WVDjmwGIP687xPA2a93CEQUwJ+sOxjdjRU+vgmMzbdU=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-gYEI9id7NhrMcPfYJgnGngM+U3cbpIqdiU6AiOgtgFg=";
+  cargoHash = "sha256-MVoTnZ84qyeQHFQ/vECP1yZ8GPzVGQ4QOT7MFxVe3cU=";
 
   nativeBuildInputs = [
     installShellFiles
