From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-parser: 8.15.0 -> 8.15.1
Date: Sat, 02 Jan 2027 14:49:56 +0000
Message-ID: <610648.patch.140dcfd6c45e@nixpkgs.nixlore.dev>
In-Reply-To: <610648@nixpkgs.nixlore.dev>
References: <610648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610648/commits/140dcfd6c45e8bc0afe9c3542b21c8a23d29f001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-parser/compare/8.15.0...8.15.1

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 03b137a2e1060d7b4c7a29eaeed2db81e9b3a91f)
---
 pkgs/development/python-modules/oelint-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index 29fc2ccfb574..0b050dfc1299 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-parser";
-  version = "8.15.0";
+  version = "8.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-parser";
     tag = finalAttrs.version;
-    hash = "sha256-5dh1mFkT3SY9O2z7d+UsG6HOFu4UuMB50SY+1PpyNYg=";
+    hash = "sha256-9dZhvFK478NpI1PsNuiOwchAEF9E8O/ayWW6BLcm9i8=";
   };
 
   pythonRelaxDeps = [
