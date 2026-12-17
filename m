From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppman: 0.5.9 -> 0.6.3
Date: Thu, 17 Dec 2026 16:59:20 +0000
Message-ID: <603840.patch.c23689685888@nixpkgs.nixlore.dev>
In-Reply-To: <603840@nixpkgs.nixlore.dev>
References: <603840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603840/commits/c23689685888f286cf5619b75786c6ccb35ba298
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/aitjcize/cppman/releases/tag/v0.6.3
---
 pkgs/by-name/cp/cppman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
index ec0dcc4bb770..bf7172873d0f 100644
--- a/pkgs/by-name/cp/cppman/package.nix
+++ b/pkgs/by-name/cp/cppman/package.nix
@@ -9,14 +9,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cppman";
-  version = "0.5.9";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aitjcize";
     repo = "cppman";
-    tag = finalAttrs.version;
-    hash = "sha256-iPJR4XAjNrBhFHZVOATPi3WwTC1/Y6HK3qmKLqbaK98=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nFAZdy6X5hu783NrIgq5rAWjKmAWcYaPAmr/2GEYBBc=";
   };
 
   build-system = with python3Packages; [
