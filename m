From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sqlalchemy: 1.2.7 -> 1.2.8
Date: Mon, 18 Jun 2018 21:19:16 +0000
Message-ID: <42180.patch.2c7b0cb56297@nixpkgs.nixlore.dev>
In-Reply-To: <42180@nixpkgs.nixlore.dev>
References: <42180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42180/commits/2c7b0cb56297a07312fa1436b9eb7820b6bdfbd7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://docs.sqlalchemy.org/en/latest/changelog/changelog_12.html#change-1.2.8
---
 pkgs/development/python-modules/sqlalchemy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 882574aa675a..3b8fc5f41658 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -11,11 +11,11 @@
 buildPythonPackage rec {
   pname = "SQLAlchemy";
   name = "${pname}-${version}";
-  version = "1.2.7";
+  version = "1.2.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d6cda03b0187d6ed796ff70e87c9a7dce2c2c9650a7bc3c022cd331416853c31";
+    sha256 = "2d5f08f714a886a1382c18be501e614bce50d362384dc089474019ce0768151c";
   };
 
   checkInputs = [
@@ -34,4 +34,4 @@ buildPythonPackage rec {
     description = "A Python SQL toolkit and Object Relational Mapper";
     license = licenses.mit;
   };
-}
\ No newline at end of file
+}
