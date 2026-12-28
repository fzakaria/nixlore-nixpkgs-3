From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-iso639: 2026.7.23 -> 2026.11.7
Date: Mon, 28 Dec 2026 03:38:29 +0000
Message-ID: <608332.patch.956a101f8b62@nixpkgs.nixlore.dev>
In-Reply-To: <608332@nixpkgs.nixlore.dev>
References: <608332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608332/commits/956a101f8b62bbb242ac2a165fbd0ca0a7701bcd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jacksonllee/iso639/compare/v2026.7.23...2026.11.7

Changelog: https://github.com/jacksonllee/iso639/blob/2026.11.7/CHANGELOG.md
---
 pkgs/development/python-modules/python-iso639/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
index 786017181de2..967f9a179bd8 100644
--- a/pkgs/development/python-modules/python-iso639/default.nix
+++ b/pkgs/development/python-modules/python-iso639/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-iso639";
-  version = "2026.7.23";
+  version = "2026.11.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jacksonllee";
     repo = "iso639";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6pJmSUbX1HTPYi7zww7gdXZAztRoWePNovvl3Se8SLI=";
+    tag = finalAttrs.version;
+    hash = "sha256-pG1UcD9A6/cruWX49Uu4fyd0YJHYe8REVvLVOljEDI0=";
   };
 
   build-system = [ setuptools ];
