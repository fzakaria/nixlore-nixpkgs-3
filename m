From: "Lucio Delelis" <ldelelis@est.frba.utn.edu.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.itypes: adjusts meta.description to fit CONTRIBUTING.md
Date: Fri, 23 Aug 2019 02:40:28 +0000
Message-ID: <67319.patch.91f69f07e03b@nixpkgs.nixlore.dev>
In-Reply-To: <67319@nixpkgs.nixlore.dev>
References: <67319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67319/commits/91f69f07e03b17912992d7ea917876b54e39cb8b
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/itypes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/itypes/default.nix b/pkgs/development/python-modules/itypes/default.nix
index 1a9bad5c9285..7d0be6e34f2e 100644
--- a/pkgs/development/python-modules/itypes/default.nix
+++ b/pkgs/development/python-modules/itypes/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "Basic immutable container types for Python.";
+    description = "Basic immutable container types for Python";
     license = licenses.bsd3;
     homepage = "https://github.com/tomchristie/itypes";
   };
