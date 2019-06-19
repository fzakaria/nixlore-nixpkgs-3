From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.redis-py: add maintainer.
Date: Wed, 19 Jun 2019 20:44:26 +0000
Message-ID: <63534.patch.53a64f8e32ce@nixpkgs.nixlore.dev>
In-Reply-To: <63534@nixpkgs.nixlore.dev>
References: <63534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63534/commits/53a64f8e32cecd0644cf858f28d04645c9ce0983
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 10 +++++-----
 pkgs/development/python-modules/redis-py/default.nix |  1 +
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79c844ce7476..2d396dd69cab 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1985,6 +1985,11 @@
     github = "gridaphobe";
     name = "Eric Seidel";
   };
+  BadDecisionsAlex = {
+    email = "Alex.Ameen.TX@gmail.com";
+    github = "BadDecisionsAlex";
+    name = "Alex Ameen";
+  };
   guibert = {
     email = "david.guibert@gmail.com";
     github = "dguibert";
@@ -3016,11 +3021,6 @@
     github = "MarcFontaine";
     name = "Marc Fontaine";
   };
-  magenbluten = {
-    email = "magenbluten@codemonkey.cc";
-    github = "magenbluten";
-    name = "magenbluten";
-  };
   magnetophon = {
     email = "bart@magnetophon.nl";
     github = "magnetophon";
diff --git a/pkgs/development/python-modules/redis-py/default.nix b/pkgs/development/python-modules/redis-py/default.nix
index 514bf9678616..375a31f0505b 100644
--- a/pkgs/development/python-modules/redis-py/default.nix
+++ b/pkgs/development/python-modules/redis-py/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
     description = "Python client for Redis key-value store";
     homepage = "https://pypi.python.org/pypi/redis/";
     license = licenses.mit;
+    maintainers = with maintainers; [ BadDecisionsAlex ];
   };
 
 }
