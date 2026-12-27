From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.angr-data: 0.3.0 -> 0.4.1
Date: Sun, 27 Dec 2026 14:03:54 +0000
Message-ID: <608064.patch.c2d8820d8012@nixpkgs.nixlore.dev>
In-Reply-To: <608064@nixpkgs.nixlore.dev>
References: <608064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608064/commits/c2d8820d8012dc37036c0e806aa91486af4a7e25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/angr-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/angr-data/default.nix b/pkgs/development/python-modules/angr-data/default.nix
index 1e5588146d9c..22f6b81cb82f 100644
--- a/pkgs/development/python-modules/angr-data/default.nix
+++ b/pkgs/development/python-modules/angr-data/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "angr-data";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "angr-data";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y1NZa/M/oZZh6m2CwBq9NGxPE7p4HZuqqaH9fm9ywJo=";
+    hash = "sha256-gBG9AQU81lz0ZQtZcZYdovbimUrNTSYiYGCMvh0HzWA=";
   };
 
   build-system = [ setuptools ];
