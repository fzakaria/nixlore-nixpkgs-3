From: "Udo Spallek" <udono@virtual-things.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tryton: 4.8.4 -> 4.8.5
Date: Wed, 22 Aug 2018 18:34:45 +0000
Message-ID: <45471.patch.e8b55c1b5c38@nixpkgs.nixlore.dev>
In-Reply-To: <45471@nixpkgs.nixlore.dev>
References: <45471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45471/commits/e8b55c1b5c3883633a5ac059c8ffadb1c6b32f06
X-GitHub-Login: udono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/tryton/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/tryton/default.nix b/pkgs/applications/office/tryton/default.nix
index 8037cc636ae0..0543bb07a111 100644
--- a/pkgs/applications/office/tryton/default.nix
+++ b/pkgs/applications/office/tryton/default.nix
@@ -14,10 +14,10 @@ with stdenv.lib;
 
 python2Packages.buildPythonApplication rec {
   pname = "tryton";
-  version = "4.8.4";
+  version = "4.8.5";
   src = python2Packages.fetchPypi {
     inherit pname version;
-    sha256 = "6cf3091424853e1270d61f3a9b15ad8e6b36a44c28becf216c324ca8dc1474b0";
+    sha256 = "43759d22b061a7a392a534d19a045fafd442ce98a0e390ee830127367dcaf4b4";
   };
   nativeBuildInputs = [ pkgconfig gobjectIntrospection ];
   propagatedBuildInputs = with python2Packages; [
