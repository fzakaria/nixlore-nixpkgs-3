From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-otbr-api: 3.2.0 -> 3.3.0
Date: Sat, 26 Dec 2026 10:39:20 +0000
Message-ID: <607590.patch.638c8e7b3399@nixpkgs.nixlore.dev>
In-Reply-To: <607590@nixpkgs.nixlore.dev>
References: <607590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607590/commits/638c8e7b33997ba6893fb1aef9021290299188ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-otbr-api/compare/3.2.0...3.3.0

Changelog: https://github.com/home-assistant-libs/python-otbr-api/releases/tag/3.3.0
---
 pkgs/development/python-modules/python-otbr-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-otbr-api/default.nix b/pkgs/development/python-modules/python-otbr-api/default.nix
index 39a26508f413..ad19427d31ed 100644
--- a/pkgs/development/python-modules/python-otbr-api/default.nix
+++ b/pkgs/development/python-modules/python-otbr-api/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-otbr-api";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "python-otbr-api";
     tag = finalAttrs.version;
-    hash = "sha256-GaYzRI1q+7udZd+SfjKB3LJ61KsI44Q5pR8itaJ374I=";
+    hash = "sha256-Q3ineH/vXGRhyCse3C4FmdGJPr6P3Q/1b2xLEJdSa/U=";
   };
 
   build-system = [ setuptools ];
