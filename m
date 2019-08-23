From: "mamueller" <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Update pkgs/top-level/all-packages.nix
Date: Fri, 23 Aug 2019 12:23:31 +0000
Message-ID: <67338.patch.76123afc277c@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/76123afc277c75a6fa1c007c67dccb18abe7adbd
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9c7c7b00f68..8c3582a98a34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5384,7 +5384,7 @@ in
   
   netcdffortran-mpi = appendToName "mpi" (netcdffortran.override {
     hdf5 = hdf5-mpi;
-    netcdf= netcdf-mpi;
+    netcdf = netcdf-mpi;
   });
 
   nco = callPackage ../development/libraries/nco { };
