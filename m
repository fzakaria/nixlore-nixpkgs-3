From: "Georges Dubus" <georges.dubus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nox: update to 0.0.3
Date: Mon, 16 May 2016 17:49:54 +0000
Message-ID: <15503.patch.7747d535b180@nixpkgs.nixlore.dev>
In-Reply-To: <15503@nixpkgs.nixlore.dev>
References: <15503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15503/commits/7747d535b18073b23f0ff90e26331bffde91d0e7
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
index 895704ec6464..d66ce319aca7 100644
--- a/pkgs/tools/package-management/nox/default.nix
+++ b/pkgs/tools/package-management/nox/default.nix
@@ -2,12 +2,12 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "nox-${version}";
-  version = "0.0.2";
+  version = "0.0.3";
   namePrefix = "";
 
   src = fetchurl {
     url = "mirror://pypi/n/nix-nox/nix-nox-${version}.tar.gz";
-    sha256 = "1wpxh5fhj8nx4yx4cvmc087cnf4iqwxf7zd7rdh2ln3pgxrjfral";
+    sha256 = "0bbd8nyvxwwz56qp82h3bln960bmpy2lczxr00h2jva1gpz5a964";
   };
 
   buildInputs = [ pythonPackages.pbr ];
