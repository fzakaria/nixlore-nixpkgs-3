From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scanpy: 1.13.0 -> 1.13.1
Date: Mon, 14 Dec 2026 23:07:19 +0000
Message-ID: <602547.patch.fe435381c606@nixpkgs.nixlore.dev>
In-Reply-To: <602547@nixpkgs.nixlore.dev>
References: <602547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602547/commits/fe435381c6065c291fa53179a5a5e1ba1338338a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214230719.XYEFkQ721eqsjBDY0iJAJvG3UhNjS0nLf7AzeYxXcOI@z>

Diff: https://github.com/scverse/scanpy/compare/1.13.0...1.13.1

Changelog: https://github.com/scverse/scanpy/releases/tag/1.13.1
---
 pkgs/development/python-modules/scanpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
index f00cbc40e948..b5c57344a2f5 100644
--- a/pkgs/development/python-modules/scanpy/default.nix
+++ b/pkgs/development/python-modules/scanpy/default.nix
@@ -62,14 +62,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scanpy";
-  version = "1.13.0";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scverse";
     repo = "scanpy";
     tag = finalAttrs.version;
-    hash = "sha256-S4PDxQbp/XQ4UCkW548syT1QE6PTmXCpx/UGpILXfHM=";
+    hash = "sha256-NL65E6JCQ82WzsSgGE/t8YUg/4916yQFBOr4SEPoWJ4=";
   };
 
   postPatch =
