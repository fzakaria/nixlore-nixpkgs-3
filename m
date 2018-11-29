From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] pythonPackages.ruamel_yaml: 0.15.80 -> 0.15.80
Date: Thu, 29 Nov 2018 14:01:55 +0000
Message-ID: <51230.patch.eba6c9d0445d@nixpkgs.nixlore.dev>
In-Reply-To: <51230@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230/commits/eba6c9d0445d29e6d1c073a28e694ca59553f15f
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruamel_yaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ruamel_yaml/default.nix b/pkgs/development/python-modules/ruamel_yaml/default.nix
index 2b378db56f42..720f2563025e 100644
--- a/pkgs/development/python-modules/ruamel_yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel_yaml/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "ruamel.yaml";
-  version = "0.15.78";
+  version = "0.15.80";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "85793c5fe321e9202eba521b0bb3e6303bcb61f6e56378f59e874ca36a7e9d5f";
+    sha256 = "4f203351575dba0829c7b1e5d376d08cf5f58e4a2b844e8ce552b3e41cd414e6";
   };
 
   # Tests cannot load the module to test
