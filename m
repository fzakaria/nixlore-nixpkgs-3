From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-seleniumlibrary: 6.9.0 -> 6.10.0
Date: Tue, 29 Dec 2026 18:34:35 +0000
Message-ID: <609052.patch.852d264fe8c5@nixpkgs.nixlore.dev>
In-Reply-To: <609052@nixpkgs.nixlore.dev>
References: <609052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609052/commits/852d264fe8c594b61a9a48bf6713b1224a3d91e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robotframework/SeleniumLibrary/compare/v6.9.0...v6.10.0

Changelog: https://github.com/robotframework/SeleniumLibrary/blob/v6.10.0/docs/SeleniumLibrary-6.10.0.rst
---
 .../python-modules/robotframework-seleniumlibrary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
index a2002907ec4c..e148ff5cbc31 100644
--- a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "robotframework-seleniumlibrary";
-  version = "6.9.0";
+  version = "6.10.0";
   pyproject = true;
 
   # no tests included in PyPI tarball
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "robotframework";
     repo = "SeleniumLibrary";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NiB1dJWivyDc1ucldQ2cs3jTWt3hHY6AGsboKPmY+mo=";
+    hash = "sha256-0jWpkqzqb/3q2/scdb59oBDogR9yjrMFvgPtwFBJjcc=";
   };
 
   build-system = [ setuptools ];
