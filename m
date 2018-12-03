From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python: uritemplate.py: 3.0.0 -> 3.0.2
Date: Mon, 03 Dec 2018 11:20:01 +0000
Message-ID: <51444.patch.9fe1bf15644c@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444/commits/9fe1bf15644cdfd802e8b4a944fd9cce3f817108
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uritemplate_py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uritemplate_py/default.nix b/pkgs/development/python-modules/uritemplate_py/default.nix
index 2fd76926d2d1..6aff82c57110 100644
--- a/pkgs/development/python-modules/uritemplate_py/default.nix
+++ b/pkgs/development/python-modules/uritemplate_py/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "uritemplate.py";
-  version = "3.0.0";
+  version = "3.0.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1k5zvc5fyyrgv33mi3p86a9jn5n0pqffs9cviz92fw6q1kf7zvmr";
+    sha256 = "e0cdeb0f55ec18e1580974e8017cd188549aacc2aba664ae756adb390b9d45b4";
   };
 
   meta = with stdenv.lib; {
