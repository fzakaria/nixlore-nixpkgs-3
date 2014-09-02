From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] h5py: Adhere to package description convention
Date: Tue, 02 Sep 2014 12:17:21 +0000
Message-ID: <3938.patch.9ac9a06f13a1@nixpkgs.nixlore.dev>
In-Reply-To: <3938@nixpkgs.nixlore.dev>
References: <3938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3938/commits/9ac9a06f13a1126c16df95f4f727eee5ea51396e
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 9ab68ac4cd2b..f4df05fa595c 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -34,9 +34,8 @@ buildPythonPackage rec {
     ;
 
   meta = {
-    description = "
-      The h5py package is a Pythonic interface to the HDF5 binary data format.
-    ";
+    description =
+      "Provides a Pythonic interface to the HDF5 binary data format";
     homepage = "http://www.h5py.org/";
     license = stdenv.lib.licenses.bsd2;
   };
