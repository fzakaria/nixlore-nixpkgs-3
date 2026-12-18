From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/41] python3Packages.boto3-stubs: 1.44.23 -> 1.45.3
Date: Fri, 18 Dec 2026 13:53:37 +0000
Message-ID: <604219.patch.88ee3813b945@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/88ee3813b9455585eb1193ae0be3c54145766044
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a9464c6ddb35..fd413b610522 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.23";
+  version = "1.45.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-YEXkNmVCQstd4gDW6P/g6eaItTRd2oPPc+YK/j6Jyq0=";
+    hash = "sha256-gYWjckIEtiwqctzLZ69UL0c+yB3SDtn/XQVMaBweAEc=";
   };
 
   build-system = [ setuptools ];
