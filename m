From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removing myself as maintainer from python packages.
Date: Tue, 07 Aug 2018 20:48:01 +0000
Message-ID: <44637.patch.5ee3758b64e3@nixpkgs.nixlore.dev>
In-Reply-To: <44637@nixpkgs.nixlore.dev>
References: <44637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44637/commits/5ee3758b64e370f99e7a926e11ff89ce4fad9d24
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-jobqueue/default.nix | 1 -
 pkgs/development/python-modules/docrep/default.nix        | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-jobqueue/default.nix b/pkgs/development/python-modules/dask-jobqueue/default.nix
index 0431b151fb11..e101894fd643 100644
--- a/pkgs/development/python-modules/dask-jobqueue/default.nix
+++ b/pkgs/development/python-modules/dask-jobqueue/default.nix
@@ -30,6 +30,5 @@ buildPythonPackage rec {
     description = "Easy deployment of Dask Distributed on job queuing systems such as PBS, Slurm, or SGE.*";
     homepage = https://github.com/dask/dask-jobqueue;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ costrouc ];
   };
 }
\ No newline at end of file
diff --git a/pkgs/development/python-modules/docrep/default.nix b/pkgs/development/python-modules/docrep/default.nix
index 38322b9d98ab..3fdbc6299771 100644
--- a/pkgs/development/python-modules/docrep/default.nix
+++ b/pkgs/development/python-modules/docrep/default.nix
@@ -28,6 +28,5 @@ buildPythonPackage rec {
     description = "Python package for docstring repetition";
     homepage = https://github.com/Chilipp/docrep;
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ costrouc ];
   };
 }
\ No newline at end of file
