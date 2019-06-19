From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.django-filter: add maintainer.
Date: Wed, 19 Jun 2019 07:06:34 +0000
Message-ID: <63504.patch.1cad1ecddb37@nixpkgs.nixlore.dev>
In-Reply-To: <63504@nixpkgs.nixlore.dev>
References: <63504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63504/commits/1cad1ecddb37999f40d436b473fa444ae1b265c2
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 5 +++++
 pkgs/development/python-modules/django-filter/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d9508ed7337e..2d396dd69cab 100644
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
diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
index 803f3227c0e0..796ddd36831f 100644
--- a/pkgs/development/python-modules/django-filter/default.nix
+++ b/pkgs/development/python-modules/django-filter/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/carltongibson/django-filter/tree/master";
     license = licenses.bsdOriginal;
     description = "Django-filter is a reusable Django application for allowing users to filter querysets dynamically.";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
   };
 
 }
