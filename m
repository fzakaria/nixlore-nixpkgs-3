From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] ty: 1.1.0 -> 1.3.0
Date: Mon, 14 Dec 2026 21:11:03 +0000
Message-ID: <602491.patch.b9e02b74fca6@nixpkgs.nixlore.dev>
In-Reply-To: <602491@nixpkgs.nixlore.dev>
References: <602491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602491/commits/b9e02b74fca6a5b727b19b08e95ce9dcc9cd2ed9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211103.5hKHjcdI7a6SGN478E1hoVS9CauklkprEdpkLe-BiY8@z>

Changelog: https://github.com/astral-sh/ty/releases/tag/1.3.0
Diff: https://github.com/astral-sh/ty/compare/1.1.0...1.3.0
(cherry picked from commit f44ad76157ff73d49b820fd46b026a7ddde21e3c)
---
 pkgs/by-name/ty/ty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 2b7d4e6a2493..643618c9036f 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "1.1.0";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-gbk9L2bvBK9/XxK3FObkxdYEMnkgEiHpekMAP/m+nkA=";
+    hash = "sha256-hCUt4DM81wUYFnNItYPqRJ2S94hp2W1tLl+fY/e8Rnc=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
