From: "Miguel Mendes Ruiz" <migmruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.flask: 1.0.3 -> 1.1.0
Date: Fri, 05 Jul 2019 10:02:01 +0000
Message-ID: <64332.patch.88fca4fd2f89@nixpkgs.nixlore.dev>
In-Reply-To: <64332@nixpkgs.nixlore.dev>
References: <64332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64332/commits/88fca4fd2f896394290086006ef1d127773d187f
X-GitHub-Login: migmruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index df39b2ea7253..e71f29b10062 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -2,12 +2,12 @@
 , itsdangerous, click, werkzeug, jinja2, pytest }:
 
 buildPythonPackage rec {
-  version = "1.0.3";
+  version = "1.1.0";
   pname = "Flask";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ad7c6d841e64296b962296c2c2dabc6543752985727af86a975072dea984b6f3";
+    sha256 = "7c660777d034644f6e9ff79db8259848e09e1114294b7c7dbde3a3836c63f015";
   };
 
   checkInputs = [ pytest ];
