From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memray: 1.20.0 -> 1.21.1
Date: Sat, 12 Dec 2026 11:42:29 +0000
Message-ID: <601275.patch.0e740417fa90@nixpkgs.nixlore.dev>
In-Reply-To: <601275@nixpkgs.nixlore.dev>
References: <601275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601275/commits/0e740417fa90c0edbb52f2bda1cdbe2996b767dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212114229.8eWyf4GGoBkmLmeM2tDFMVgEsTjX-27tzeZqPCq2ibM@z>

Diff: https://github.com/bloomberg/memray/compare/v1.20.0...v1.21.1

Changelog: https://github.com/bloomberg/memray/releases/tag/v1.21.1
---
 pkgs/development/python-modules/memray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/memray/default.nix b/pkgs/development/python-modules/memray/default.nix
index fe9561726023..21ecb6d5950b 100644
--- a/pkgs/development/python-modules/memray/default.nix
+++ b/pkgs/development/python-modules/memray/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "memray";
-  version = "1.20.0";
+  version = "1.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bloomberg";
     repo = "memray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vllaJazm4sdQaJKd3FxiLl5JO8yWKvQnW2Lajhld37c=";
+    hash = "sha256-vRr+jdGKLLG1pIjTQ5IhqJ8eLb/V7x1xSXbo8lYv86Q=";
   };
 
   patches = [
