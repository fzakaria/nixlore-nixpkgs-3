From: "Kevin Amado" <kamado@fluidattacks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyyaml: 5.1.2 -> 5.2.0
Date: Fri, 27 Dec 2019 02:24:56 +0000
Message-ID: <76565.patch.3077012bf7d8@nixpkgs.nixlore.dev>
In-Reply-To: <76565@nixpkgs.nixlore.dev>
References: <76565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76565/commits/3077012bf7d836b4cb7bb31740674287cee59f22
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upgrade PyYAML to the current stable version
- Tested in both python and python3

Closes #76564
---
 pkgs/development/python-modules/pyyaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index a5cf530a3003..bedd69eade0d 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "PyYAML";
-  version = "5.1.2";
+  version = "5.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "01adf0b6c6f61bd11af6e10ca52b7d4057dd0be0343eb9283c878cf3af56aee4";
+    sha256 = "0v1lwxbn0x2s6lbj7iqbn4gpy6rxf17jqvpcqb1jjbaq5k58xvn0";
   };
 
   # force regeneration using Cython
