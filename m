From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: 0-unstable-2026-07-19 -> 0-unstable-2026-12-26
Date: Thu, 31 Dec 2026 11:21:23 +0000
Message-ID: <609784.patch.c525fada8d48@nixpkgs.nixlore.dev>
In-Reply-To: <609784@nixpkgs.nixlore.dev>
References: <609784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609784/commits/c525fada8d483cc9b5e598d91d89b540628f391e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #607795 to release-26.11.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/io/ioquake3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 44aac924ac43..f53a6c66fd3d 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ioquake3";
-  version = "0-unstable-2026-07-19";
+  version = "0-unstable-2026-12-26";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ioquake";
     repo = "ioq3";
-    rev = "588393618dbc82e7207c21c6ddecca229944a03a";
-    hash = "sha256-BiyBg+Jy8V2v119NqcX/YUwDb8zZdq7+FfjWNenaEA4=";
+    rev = "d145e39361b1463814d27476c319438b9e65877e";
+    hash = "sha256-y0DGGgr7R6zOhGQNZxnphqygOSfVKtlmvM4J0ErS4AE=";
   };
 
   nativeBuildInputs = [
