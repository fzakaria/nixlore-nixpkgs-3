From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycfmodel: 2.1.5 -> 2.1.6
Date: Fri, 25 Dec 2026 09:17:09 +0000
Message-ID: <607157.patch.b4fca342b7be@nixpkgs.nixlore.dev>
In-Reply-To: <607157@nixpkgs.nixlore.dev>
References: <607157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607157/commits/b4fca342b7be86767497000838d7b016c0d41810
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/pycfmodel/compare/v2.1.5...v2.1.6

Changelog: https://github.com/Skyscanner/pycfmodel/releases/tag/v2.1.6
---
 pkgs/development/python-modules/pycfmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycfmodel/default.nix b/pkgs/development/python-modules/pycfmodel/default.nix
index 9fd821632efe..58f991361c00 100644
--- a/pkgs/development/python-modules/pycfmodel/default.nix
+++ b/pkgs/development/python-modules/pycfmodel/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycfmodel";
-  version = "2.1.5";
+  version = "2.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "pycfmodel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-82FDg2qLmgrMlS3P+OcAPL0ULEajv463DLgVaToQ4gs=";
+    hash = "sha256-xkf0BB0GFOmphS8BqLRX1JU4K4nqUdYAu48aEHZzJu4=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
