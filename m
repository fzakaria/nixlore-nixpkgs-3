From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] pythonPackages.{nibabel,nipype,prov,pydotplus,xvfbwrapper}: Remove name
Date: Sat, 20 Jan 2018 11:04:51 +0000
Message-ID: <34077.patch.100bf5ae98a0@nixpkgs.nixlore.dev>
In-Reply-To: <34077@nixpkgs.nixlore.dev>
References: <34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34077/commits/100bf5ae98a0c3031008bd646ef1951d870ae449
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix     | 1 -
 pkgs/development/python-modules/nipype/default.nix      | 1 -
 pkgs/development/python-modules/prov/default.nix        | 1 -
 pkgs/development/python-modules/pydotplus/default.nix   | 1 -
 pkgs/development/python-modules/xvfbwrapper/default.nix | 1 -
 5 files changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index 5aba6ffd71ec..7db4378a6e63 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -7,7 +7,6 @@
 }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "nibabel";
   version = "2.2.0";
 
diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
index c5174d7f94dd..8ee6eeb104b4 100644
--- a/pkgs/development/python-modules/nipype/default.nix
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -28,7 +28,6 @@
 assert !isPy3k -> configparser != null;
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "nipype";
   version = "0.14.0";
 
diff --git a/pkgs/development/python-modules/prov/default.nix b/pkgs/development/python-modules/prov/default.nix
index ce9a3e7d56cd..f80a3a1babfe 100644
--- a/pkgs/development/python-modules/prov/default.nix
+++ b/pkgs/development/python-modules/prov/default.nix
@@ -10,7 +10,6 @@
 }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "prov";
   version = "1.5.0";
 
diff --git a/pkgs/development/python-modules/pydotplus/default.nix b/pkgs/development/python-modules/pydotplus/default.nix
index 0640374fa656..03b594a131a0 100644
--- a/pkgs/development/python-modules/pydotplus/default.nix
+++ b/pkgs/development/python-modules/pydotplus/default.nix
@@ -6,7 +6,6 @@
 }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "pydotplus";
   version = "2.0.2";
 
diff --git a/pkgs/development/python-modules/xvfbwrapper/default.nix b/pkgs/development/python-modules/xvfbwrapper/default.nix
index 4a26267fa80e..0758baacff8a 100644
--- a/pkgs/development/python-modules/xvfbwrapper/default.nix
+++ b/pkgs/development/python-modules/xvfbwrapper/default.nix
@@ -5,7 +5,6 @@
 }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "xvfbwrapper";
   version = "0.2.9";
 
