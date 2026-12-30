From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paramiko: 5.0.0 -> 5.1.0
Date: Wed, 30 Dec 2026 05:27:34 +0000
Message-ID: <609295.patch.1e126ca35e82@nixpkgs.nixlore.dev>
In-Reply-To: <609295@nixpkgs.nixlore.dev>
References: <609295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609295/commits/1e126ca35e82c788a40b45e718a4e56f323b8607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paramiko/paramiko/compare/5.0.0...5.1.0

Changelog: https://github.com/paramiko/paramiko/blob/5.1.0/sites/www/changelog.rst
---
 pkgs/development/python-modules/paramiko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index 5e99e2ce79d5..e9c6e3c54955 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "paramiko";
-  version = "5.0.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paramiko";
     repo = "paramiko";
     tag = finalAttrs.version;
-    hash = "sha256-zzbM2oGaZ5jkIN7LyDGuMAKSpSmUwpBbup6MBVdTaXA=";
+    hash = "sha256-iJJcgO3GA5eepgmh/zyY8R8SDjqcsMBryazAzb+/A8w=";
   };
 
   build-system = [ setuptools ];
