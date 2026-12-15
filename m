From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Tue, 15 Dec 2026 08:17:03 +0000
Message-ID: <602680.patch.9adf18facaf5@nixpkgs.nixlore.dev>
In-Reply-To: <602680@nixpkgs.nixlore.dev>
References: <602680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602680/commits/9adf18facaf5801e8a1916e34310549c118f745d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/joerick/pyinstrument/releases/tag/v5.1.4
(cherry picked from commit 1ca8e5a5a452daead0b85a75f1aaa764cd2d24df)
---
 pkgs/development/python-modules/pyinstrument/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstrument/default.nix b/pkgs/development/python-modules/pyinstrument/default.nix
index c3c5f3ccf435..808f79d04e12 100644
--- a/pkgs/development/python-modules/pyinstrument/default.nix
+++ b/pkgs/development/python-modules/pyinstrument/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyinstrument";
-  version = "5.1.3";
+  version = "5.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joerick";
     repo = "pyinstrument";
     tag = "v${version}";
-    hash = "sha256-eq1nclGpaBOW52UCzUeZHsq6GwMdkT2IU8RhnnuKirM=";
+    hash = "sha256-b4Xz+fF8fvyCWPHplq8N+5vaVu55hhgSunyEOv10rgk=";
   };
 
   nativeBuildInputs = [
