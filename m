From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.57 -> 0.3.58
Date: Fri, 25 Dec 2026 09:00:09 +0000
Message-ID: <607152.patch.a7f231c066be@nixpkgs.nixlore.dev>
In-Reply-To: <607152@nixpkgs.nixlore.dev>
References: <607152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607152/commits/a7f231c066be6e7c2f5b3785b53d6dd3ea8de18a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 0f89d32fb11c..551f6bca4457 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.57";
+  version = "0.3.58";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-t3hyrlU1phyGjUG+QqHZ0gWRTVcUcqJsBGD29OAtm30=";
+    hash = "sha256-sKZ27UNLl88gpEF3r5tniDUHyztVQDJcuumziF0T5sM=";
   };
 
   build-system = [ setuptools ];
