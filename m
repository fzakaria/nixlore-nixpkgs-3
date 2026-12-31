From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.snowballstemmer: 3.1.1 -> 3.2.1
Date: Thu, 31 Dec 2026 06:30:57 +0000
Message-ID: <609717.patch.d7e66d285704@nixpkgs.nixlore.dev>
In-Reply-To: <609717@nixpkgs.nixlore.dev>
References: <609717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609717/commits/d7e66d2857042385c9ee09ac32d4a3c063eb28eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/snowballstem/snowball/blob/v3.2.1/NEWS
---
 pkgs/development/python-modules/snowballstemmer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowballstemmer/default.nix b/pkgs/development/python-modules/snowballstemmer/default.nix
index c79db143011d..b952b54db14f 100644
--- a/pkgs/development/python-modules/snowballstemmer/default.nix
+++ b/pkgs/development/python-modules/snowballstemmer/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "snowballstemmer";
-  version = "3.1.1";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-4Hu8VKDXmP5gEKEjmEIuYqi/u6lcOU/QlW71jLTT4mA=";
+    hash = "sha256-n7WY3Rfa/ns2eWBbQKpURS3F+tL7Z8hg//7wX2eGf+c=";
   };
 
   build-system = [ setuptools ];
