From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin-3k: 3000.24.1 -> 3000.24.3
Date: Sun, 27 Dec 2026 16:09:25 +0000
Message-ID: <608115.patch.b8fd71eeaf03@nixpkgs.nixlore.dev>
In-Reply-To: <608115@nixpkgs.nixlore.dev>
References: <608115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608115/commits/b8fd71eeaf03e8125847450cdfe0ada7ae005d4c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe3bbc728d10be7572665f54e54725e186b38fcc)
---
 pkgs/by-name/ol/olivetin-3k/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin-3k/package.nix b/pkgs/by-name/ol/olivetin-3k/package.nix
index 96a1bf4dce04..79743796a9e9 100644
--- a/pkgs/by-name/ol/olivetin-3k/package.nix
+++ b/pkgs/by-name/ol/olivetin-3k/package.nix
@@ -16,13 +16,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "olivetin";
-  version = "3000.24.1";
+  version = "3000.24.3";
 
   src = fetchFromGitHub {
     owner = "OliveTin";
     repo = "OliveTin";
     tag = finalAttrs.version;
-    hash = "sha256-kK+PuDE15QcdZyokJPTNHhD3w9b90ML7JYu73xnuEB4=";
+    hash = "sha256-K8NQz8PmhDH1qDHXmohbHYMRWjlS0W+uRmt5Vswyn7Q=";
   };
 
   modRoot = "service";
@@ -82,7 +82,7 @@ buildGoModule (finalAttrs: {
     pname = "olivetin-webui";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-E0vtAmbdZmkPDOf6dExLHDmy57IMBjOh0mxq1kwubfg=";
+    npmDepsHash = "sha256-ZlYWBJW4Su0BWBYRsPTUlIPWm2SAx4FV4RG4FUUs/9U=";
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
 
