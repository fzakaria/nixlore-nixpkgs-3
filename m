From: =?utf-8?q?Markus_Partheym=C3=BCller?= <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] edk2: Fix style
Date: Mon, 20 Apr 2020 07:58:19 +0000
Message-ID: <85603.patch.fe8afcb99384@nixpkgs.nixlore.dev>
In-Reply-To: <85603@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603/commits/fe8afcb993845505042b41f09a9c98f6748d7af2
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 24 ++++++++++-----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 2ba02a294880..eb658431c926 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -1,16 +1,16 @@
 {
-    stdenv,
-    clangStdenv,
-    fetchgit,
-    fetchpatch,
-    libuuid,
-    python3,
-    iasl,
-    bc,
-    clang_9,
-    llvmPackages_9,
-    overrideCC,
-    lib,
+  stdenv,
+  clangStdenv,
+  fetchgit,
+  fetchpatch,
+  libuuid,
+  python3,
+  iasl,
+  bc,
+  clang_9,
+  llvmPackages_9,
+  overrideCC,
+  lib,
 }:
 
 let
