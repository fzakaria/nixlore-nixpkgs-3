From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] aws-c-http: 1.0.0 -> 1.3.1
Date: Sat, 12 Dec 2026 15:20:04 +0000
Message-ID: <601400.patch.3c4d0dd6f9be@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/3c4d0dd6f9be0f6900c20d207b23a2a6ff4410cc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152004.IrrAlF9QtpRiI52fKZE8AC5J3b6oq2sKD7YsOq12TZY@z>

Diff: https://github.com/awslabs/aws-c-http/compare/v1.0.0...v1.3.1
---
 pkgs/by-name/aw/aws-c-http/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-http/package.nix b/pkgs/by-name/aw/aws-c-http/package.nix
index 76d5080fe9db..3ae4c336d207 100644
--- a/pkgs/by-name/aw/aws-c-http/package.nix
+++ b/pkgs/by-name/aw/aws-c-http/package.nix
@@ -14,13 +14,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-http";
   # nixpkgs-update: no auto update
-  version = "1.0.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-http";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P2/YahGYuX8TiY4sJYU+QSlDroAUyFTFLGeZIqEYGi4=";
+    hash = "sha256-7fPU/bld3LBsEGkmzIbVJvO9bIai8KNz/GhCPGla1zo=";
   };
 
   nativeBuildInputs = [
