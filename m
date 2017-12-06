From: "Maik Figura" <maik@maikfigura.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] 0.3.1 -> 0.6.0
Date: Wed, 06 Dec 2017 20:05:58 +0000
Message-ID: <32391.patch.38925de8400c@nixpkgs.nixlore.dev>
In-Reply-To: <32391@nixpkgs.nixlore.dev>
References: <32391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32391/commits/38925de8400cd0d94d4e225857f362c24f0a7be8
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pluggy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index d1040ded7870..1754200da88d 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -1,12 +1,12 @@
 { stdenv, buildPythonPackage, fetchPypi, pytest, six, doCheck ? true }:
 buildPythonPackage rec {
   pname = "pluggy";
-  version = "0.3.1";
+  version = "0.6.0";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "18qfzfm40bgx672lkg8q9x5hdh76n7vax99aank7vh2nw21wg70m";
+    sha256 = "7f8ae7f5bdf75671a718d2daf0a64b7885f74510bcd98b1a0bb420eb9a9d0cff";
   };
 
   # Circular dependency on pytest
