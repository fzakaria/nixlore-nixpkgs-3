From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-socks: 3.1.1 -> 3.2.2
Date: Tue, 22 Dec 2026 01:39:41 +0000
Message-ID: <605806.patch.5ec7cfa95064@nixpkgs.nixlore.dev>
In-Reply-To: <605806@nixpkgs.nixlore.dev>
References: <605806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605806/commits/5ec7cfa9506403eac88e6879d229f8e1b78e63a8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/romis2012/python-socks/compare/v3.1.1...v3.2.2

Changelog: https://github.com/romis2012/python-socks/releases/tag/v3.2.2
---
 pkgs/development/python-modules/python-socks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index fc74b64ba091..3be10849201b 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-socks";
-  version = "3.1.1";
+  version = "3.2.2";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "romis2012";
     repo = "python-socks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4+3z/n8DTVRK0/f/MNy8gvnRwA69WwPvLSCFEN/dOvk=";
+    hash = "sha256-2ST8MjpY6GvbvwmYEOaB7981Hs+rLtwdZCieTIu5e5A=";
   };
 
   build-system = [ setuptools ];
