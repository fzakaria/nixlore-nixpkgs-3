From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.oelint-parser: 8.14.0 -> 8.14.1
Date: Sun, 27 Dec 2026 09:12:11 +0000
Message-ID: <607970.patch.8b25e48d473a@nixpkgs.nixlore.dev>
In-Reply-To: <607970@nixpkgs.nixlore.dev>
References: <607970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607970/commits/8b25e48d473a79962918b3ef529622645f863122
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-parser/releases/tag/8.14.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/oelint-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index c9ab9b6e9a77..9245293b8046 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-parser";
-  version = "8.14.0";
+  version = "8.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-parser";
     tag = finalAttrs.version;
-    hash = "sha256-J3c4JNCEeHCwgPddbGUl+LFI0CU3YQd5esqfYCp6dEw=";
+    hash = "sha256-mHugzD6BphL+Sav9vDZLxDATZKGRH0WlqGNGYSAeb40=";
   };
 
   pythonRelaxDeps = [
