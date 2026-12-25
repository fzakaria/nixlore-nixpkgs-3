From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idna: 3.21 -> 3.22
Date: Fri, 25 Dec 2026 20:43:46 +0000
Message-ID: <607376.patch.38729934ef76@nixpkgs.nixlore.dev>
In-Reply-To: <607376@nixpkgs.nixlore.dev>
References: <607376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607376/commits/38729934ef768805f216b4533c5096184f983b16
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kjd/idna/compare/v3.21...v3.22

Changelog: https://github.com/kjd/idna/blob/v3.22/HISTORY.md
---
 pkgs/development/python-modules/idna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index e1faebaf473b..6dcdfe2da179 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "idna";
-  version = "3.21";
+  version = "3.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kjd";
     repo = "idna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gv9O1tdyY9u0+bLqdMPdeMJhO2iw+4vwZbaQAk9EBxI=";
+    hash = "sha256-89kACx1pfA1cGf0ZhuvLPfwyhMwr1Dtdw0xcL1kLh8s=";
   };
 
   build-system = [ flit-core ];
