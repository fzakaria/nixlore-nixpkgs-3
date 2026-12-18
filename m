From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pylsqpack: 1.0.0 -> 1.1.3
Date: Fri, 18 Dec 2026 20:38:30 +0000
Message-ID: <604391.patch.f32ef3677776@nixpkgs.nixlore.dev>
In-Reply-To: <604391@nixpkgs.nixlore.dev>
References: <604391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604391/commits/f32ef3677776ec0e8f1c0ea7563da4e2ac41647c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsqpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylsqpack/default.nix b/pkgs/development/python-modules/pylsqpack/default.nix
index 16e84e80b6c6..d2105d151e68 100644
--- a/pkgs/development/python-modules/pylsqpack/default.nix
+++ b/pkgs/development/python-modules/pylsqpack/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pylsqpack";
-  version = "1.0.0";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RnStwsgzwccKNkVPV3Tp3vlPwxCeSoRk2ASvKiAwlXo=";
+    hash = "sha256-zU3hyRS+I56ZtiUfDAPO7KX+TRncZ7cn6SHc89NYfU0=";
   };
 
   build-system = [ setuptools ];
