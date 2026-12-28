From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.coverage: 7.18.0 -> 7.18.1
Date: Mon, 28 Dec 2026 03:21:37 +0000
Message-ID: <608326.patch.84c5383dab6b@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/84c5383dab6baf1efaef051e2c3baa54945521fd
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.18.0...7.18.1

Changelog: https://github.com/coveragepy/coveragepy/blob/7.18.1/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 90aa8e9616dc..dc3dcecb0c96 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.18.0";
+  version = "7.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-EIHwsySBhTKpapRZPSdXaKbu/xtUlOSKVwqLhHRSoxg=";
+    hash = "sha256-IWOezv0Oxc2hkbsqPUQ6sbFnPIrkquOCYb+K0SwYR0E=";
   };
 
   build-system = [ setuptools ];
