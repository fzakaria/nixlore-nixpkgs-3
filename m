From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.56 -> 0.3.57
Date: Mon, 14 Dec 2026 20:27:43 +0000
Message-ID: <602470.patch.51198ea244f9@nixpkgs.nixlore.dev>
In-Reply-To: <602470@nixpkgs.nixlore.dev>
References: <602470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602470/commits/51198ea244f9e39a3e1b906df8e0327bbefef33a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 1659bebe1944..0f89d32fb11c 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.56";
+  version = "0.3.57";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-+5H6HGhld6IHt1+s/Vb0OJNQIliZpay5JTey/oRHSVs=";
+    hash = "sha256-t3hyrlU1phyGjUG+QqHZ0gWRTVcUcqJsBGD29OAtm30=";
   };
 
   build-system = [ setuptools ];
