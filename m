From: "mamueller" <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] Update pkgs/development/python-modules/netcdf4/default.nix
Date: Fri, 23 Aug 2019 12:23:36 +0000
Message-ID: <67338.patch.2c49463ea837@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/2c49463ea83720f5efba0f74cd7a468251d2bf24
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/python-modules/netcdf4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 77e03510b37f..79617886290e 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage rec {
   
   passthru = {
     mpiSupport = mpiSupport;
-    inherit mpi;
+    inherit mpi mpiSupport;
   }; 
 
   meta = with stdenv.lib; {
