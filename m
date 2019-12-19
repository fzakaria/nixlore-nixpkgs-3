From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python: pybullet: 2.5.8 -> 2.6.0
Date: Thu, 19 Dec 2019 19:34:53 +0000
Message-ID: <76059.patch.76accbec9942@nixpkgs.nixlore.dev>
In-Reply-To: <76059@nixpkgs.nixlore.dev>
References: <76059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76059/commits/76accbec9942f1267e102f361205c6865b9658af
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybullet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybullet/default.nix b/pkgs/development/python-modules/pybullet/default.nix
index b17e8a5aa94a..d0fc6709c2e3 100644
--- a/pkgs/development/python-modules/pybullet/default.nix
+++ b/pkgs/development/python-modules/pybullet/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "pybullet";
-  version = "2.5.8";
+  version = "2.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5824e902e0dd8bf7177ce5d9e038c6b04be65f72621fe13f93ec15c9d9c85a49";
+    sha256 = "5a75a4fc828f59a538e6b6381cfb37019193829beca4da2acf8cd0a749cf63b8";
   };
 
   buildInputs = [
