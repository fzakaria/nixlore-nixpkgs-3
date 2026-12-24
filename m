From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocmakelsp: 0.12.0 -> 0.12.1
Date: Thu, 24 Dec 2026 21:34:01 +0000
Message-ID: <607047.patch.c0aab21cbf3b@nixpkgs.nixlore.dev>
In-Reply-To: <607047@nixpkgs.nixlore.dev>
References: <607047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607047/commits/c0aab21cbf3b9e6bd807385f7ae2ab8e0ba0e714
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocmakelsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neocmakelsp/package.nix b/pkgs/by-name/ne/neocmakelsp/package.nix
index fc5f2984e4cb..e15333b92555 100644
--- a/pkgs/by-name/ne/neocmakelsp/package.nix
+++ b/pkgs/by-name/ne/neocmakelsp/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neocmakelsp";
-  version = "0.12.0";
+  version = "0.12.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "neocmakelsp";
     repo = "neocmakelsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3S2Uz4WvuVik1tkavpmQq47nU9fiVWUFrQtVGe38I/Y=";
+    hash = "sha256-KxzCTSqYkDsgSyZcLhfIC04uBPYkwAS9zPQlEVzuA9c=";
   };
 
-  cargoHash = "sha256-V0r7uEGCRdkzD2X0VBP9zD7+s3+WQj+TuajGlZiK1DI=";
+  cargoHash = "sha256-oyJfP7aT/+b7u6B2lV4bzZ+7IIIRjLitd0NJHUkbcqY=";
 
   nativeBuildInputs = [
     installShellFiles
