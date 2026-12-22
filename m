From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.911 -> 2.25.912
Date: Tue, 22 Dec 2026 01:20:47 +0000
Message-ID: <605798.patch.9ebe3d222105@nixpkgs.nixlore.dev>
In-Reply-To: <605798@nixpkgs.nixlore.dev>
References: <605798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605798/commits/9ebe3d222105ef257b531da24101ef6889c548a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.911...2.25.912

Changelog: https://github.com/jawah/urllib3.future/blob/2.25.912/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 9172aa86b61d..451a8f965ff4 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.911";
+  version = "2.25.912";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-1kDSy9dPSI0BO+DwGlgyXJ5B6x6Ogpok5RuMCZU+J/o=";
+    hash = "sha256-CAUPX74XfHn2V1rgvJ7VYlZr5k4Of414w5b69Ppea/E=";
   };
 
   postPatch = ''
