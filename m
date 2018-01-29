From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Remove redundant name attribute
Date: Mon, 29 Jan 2018 10:56:33 +0000
Message-ID: <34379.patch.1df411ccfc92@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/1df411ccfc9288005608c6ac2fe9c1ea6996f3bf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprof2calltree/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyprof2calltree/default.nix b/pkgs/development/python-modules/pyprof2calltree/default.nix
index 8fab392f4897..48b8956bafc8 100644
--- a/pkgs/development/python-modules/pyprof2calltree/default.nix
+++ b/pkgs/development/python-modules/pyprof2calltree/default.nix
@@ -1,7 +1,6 @@
 { lib, buildPythonApplication, fetchPypi }:
 
 buildPythonApplication rec {
-  name = "${pname}-${version}";
   pname = "pyprof2calltree";
   version = "1.4.3";
 
