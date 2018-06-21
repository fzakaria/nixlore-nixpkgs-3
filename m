From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ldap3: 2.4.1 -> 2.5
Date: Thu, 21 Jun 2018 18:27:38 +0000
Message-ID: <42338.patch.489ac3a43b18@nixpkgs.nixlore.dev>
In-Reply-To: <42338@nixpkgs.nixlore.dev>
References: <42338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42338/commits/489ac3a43b18a047e50feaa40e2fdbd14f844950
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldap3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldap3/default.nix b/pkgs/development/python-modules/ldap3/default.nix
index a58090680cd9..8e07a49d4c7e 100644
--- a/pkgs/development/python-modules/ldap3/default.nix
+++ b/pkgs/development/python-modules/ldap3/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchPypi, buildPythonPackage, gssapi, pyasn1 }:
 
 buildPythonPackage rec {
-  version = "2.4.1";
+  version = "2.5";
   pname = "ldap3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1a66pc00az0nx9kvhzidbg099pvk52ngycf891bp5jyfm1ahvzp8";
+    sha256 = "117392bma5hlc9x2gq34av7zrz974r041h5lcy45lw8zk2y8n1sm";
   };
 
   buildInputs = [ gssapi ];
