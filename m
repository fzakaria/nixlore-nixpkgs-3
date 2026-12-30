From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torch-mlir: 0-unstable-2026-12-28 -> 20261101-unstable-2026-12-30
Date: Wed, 30 Dec 2026 09:47:08 +0000
Message-ID: <609366.patch.c7005bf3d856@nixpkgs.nixlore.dev>
In-Reply-To: <609366@nixpkgs.nixlore.dev>
References: <609366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609366/commits/c7005bf3d856551e80d62ed167e9778aa604d175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch-mlir/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch-mlir/default.nix b/pkgs/development/python-modules/torch-mlir/default.nix
index 2f7ca3b1bc90..f17dd95dbe82 100644
--- a/pkgs/development/python-modules/torch-mlir/default.nix
+++ b/pkgs/development/python-modules/torch-mlir/default.nix
@@ -26,15 +26,15 @@ buildPythonPackage.override { stdenv = clangStdenv; } (
   in
   {
     pname = "torch-mlir";
-    version = "0-unstable-2026-12-28";
+    version = "20261101-unstable-2026-12-30";
     pyproject = false;
 
     src = fetchFromGitHub {
       owner = "llvm";
       repo = "torch-mlir";
-      rev = "7d5b120fba4ff73390d7dead9654f1eb007c8740";
+      rev = "ef8807b6cfc9a0539453febb96558bbce20f7b9e";
       fetchSubmodules = true;
-      hash = "sha256-RU+Gs35c+YhR7V+22pW1W0Y1dPF0y8ksx26L1ncLbvE=";
+      hash = "sha256-1s5Udn66cOPpmEEQwXUGrxdvWNyGUOByENAUH3iJ/w8=";
     };
 
     requiredSystemFeatures = [ "big-parallel" ];
