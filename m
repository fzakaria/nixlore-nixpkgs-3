From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.oelint-parser: 8.14.1 -> 8.15.0
Date: Thu, 31 Dec 2026 19:51:21 +0000
Message-ID: <609932.patch.e4974639b182@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/e4974639b182e5b8006fe7e709f633ed3fc8aba1
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-parser/releases/tag/8.15.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/oelint-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index 9245293b8046..29fc2ccfb574 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-parser";
-  version = "8.14.1";
+  version = "8.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-parser";
     tag = finalAttrs.version;
-    hash = "sha256-mHugzD6BphL+Sav9vDZLxDATZKGRH0WlqGNGYSAeb40=";
+    hash = "sha256-5dh1mFkT3SY9O2z7d+UsG6HOFu4UuMB50SY+1PpyNYg=";
   };
 
   pythonRelaxDeps = [
