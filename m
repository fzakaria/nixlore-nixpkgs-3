From: "remche" <remche@remche.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Yade: init at 2017.01a
Date: Mon, 26 Jun 2017 10:19:42 +0000
Message-ID: <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
In-Reply-To: <26873@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873/commits/488bc5ba36bc637126e6b93d9d441b3880aaa8c3
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/yade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
index 12c5d9cc9abe..509ca20538d5 100644
--- a/pkgs/applications/science/physics/yade/default.nix
+++ b/pkgs/applications/science/physics/yade/default.nix
@@ -2,7 +2,7 @@
 boost, cgal, loki, pythonFull, eigen3_3, bzip2, zlib, openblas, vtk, gmp, gts, metis,
 mpfr, suitesparse, glib, pcre } :
 
-let 
+let
 
     pythonPackages = python27Packages;
 
@@ -52,7 +52,7 @@ in
       python2Packages.wrapPython
     ];
 
-    buildInputs = [ 
+    buildInputs = [
       boost
       cgal
       loki
