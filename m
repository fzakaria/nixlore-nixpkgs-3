From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] parmetis: set license to unfree
Date: Thu, 10 Jan 2019 20:01:35 +0000
Message-ID: <53775.patch.79d91454693c@nixpkgs.nixlore.dev>
In-Reply-To: <53775@nixpkgs.nixlore.dev>
References: <53775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53775/commits/79d91454693c4f79a754e5ea1946ea549e00c8af
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generic unfree license fits best
---
 pkgs/development/libraries/science/math/parmetis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/parmetis/default.nix b/pkgs/development/libraries/science/math/parmetis/default.nix
index 6091031a115a..ca35ce2f4134 100644
--- a/pkgs/development/libraries/science/math/parmetis/default.nix
+++ b/pkgs/development/libraries/science/math/parmetis/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "ParMETIS is an MPI-based parallel library that implements a variety of algorithms for partitioning unstructured graphs, meshes, and for computing fill-reducing orderings of sparse matrices";
     homepage = http://glaros.dtc.umn.edu/gkhome/metis/parmetis/overview;
     platforms = platforms.all;
-    license = licenses.cc-by-nc-sa-20;
+    license = licenses.unfree;
     maintainers = [ maintainers.costrouc ];
   };
 }
