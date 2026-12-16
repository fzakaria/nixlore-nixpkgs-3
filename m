From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multidict: 7.2.1 -> 7.3.0
Date: Wed, 16 Dec 2026 17:29:33 +0000
Message-ID: <603288.patch.9b590e9b4575@nixpkgs.nixlore.dev>
In-Reply-To: <603288@nixpkgs.nixlore.dev>
References: <603288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603288/commits/9b590e9b4575b0b7c459ffc0e3aaecff43e14296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/multidict/compare/v7.2.1...v7.3.0

Changelog: https://github.com/aio-libs/multidict/blob/v7.3.0/CHANGES.rst
---
 pkgs/development/python-modules/multidict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multidict/default.nix b/pkgs/development/python-modules/multidict/default.nix
index f853cdec6479..4c259416d2b0 100644
--- a/pkgs/development/python-modules/multidict/default.nix
+++ b/pkgs/development/python-modules/multidict/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multidict";
-  version = "7.2.1";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "multidict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qxBtZg04UED64H5QRBb1Hw5O3pY4I/Jy/N7HamgwKzM=";
+    hash = "sha256-jGVLdgyBs7oq/B0ahIp5pnnvNyNuc1OzgbhGar76xS8=";
   };
 
   postPatch = ''
