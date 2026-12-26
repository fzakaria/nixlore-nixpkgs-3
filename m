From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigwood: 1.2.0 -> 1.2.1
Date: Sat, 26 Dec 2026 10:41:06 +0000
Message-ID: <607594.patch.5a869d4ce3b0@nixpkgs.nixlore.dev>
In-Reply-To: <607594@nixpkgs.nixlore.dev>
References: <607594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607594/commits/5a869d4ce3b01e383f18509aa38724b9c1ee95c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/helixmap/sigwood/compare/v1.2.0...v1.2.1

Changelog: https://github.com/helixmap/sigwood/blob/refs/tags/v1.2.1/CHANGELOG.md
---
 pkgs/by-name/si/sigwood/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigwood/package.nix b/pkgs/by-name/si/sigwood/package.nix
index 11c499885cc7..991bb9ec9f82 100644
--- a/pkgs/by-name/si/sigwood/package.nix
+++ b/pkgs/by-name/si/sigwood/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sigwood";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "helixmap";
     repo = "sigwood";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNcrSXnDDs3NDXBxu8U93rdt8VXxYqwAXaq+6Ugr1cE=";
+    hash = "sha256-w4RuirBtgTqkX99KF6q2eT+rpwXQg4WySU7yxuDZE+E=";
   };
 
   pythonRelaxDeps = [ "pandas" ];
