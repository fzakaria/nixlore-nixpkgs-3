From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycryptodome: 4.6.0 -> 4.8.1
Date: Thu, 31 Dec 2026 03:21:43 +0000
Message-ID: <609695.patch.00511dd29cce@nixpkgs.nixlore.dev>
In-Reply-To: <609695@nixpkgs.nixlore.dev>
References: <609695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609695/commits/00511dd29ccec8a1035302d684dba810ab2ae45b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Legrandin/pycryptodome/compare/v4.6.0...v4.8.1

Changelog: https://github.com/Legrandin/pycryptodome/blob/v4.8.1/Changelog.rst
---
 pkgs/development/python-modules/pycryptodome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index 3d46401c0266..8cac593eab2d 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycryptodome";
-  version = "4.6.0";
+  version = "4.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Legrandin";
     repo = "pycryptodome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JZgNPikN4Wl4ky44zQt66zAVk1udA4B+HwPGbQKRdik=";
+    hash = "sha256-fEWlj9JTBjDeb6jY/n1nL8v7wewBRqmVMXV0EDznAu4=";
   };
 
   build-system = [ setuptools ];
