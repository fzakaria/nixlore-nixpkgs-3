From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanum-gothic-coding: move to where most fonts are (NFCI)
Date: Wed, 01 May 2019 00:40:03 +0000
Message-ID: <60554.patch.e76466aca378@nixpkgs.nixlore.dev>
In-Reply-To: <60554@nixpkgs.nixlore.dev>
References: <60554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60554/commits/e76466aca378f86c36541efb9d007b654f4bb915
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 962fcd90f08b..2d3b9ea7f414 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4025,8 +4025,6 @@ in
     pythonPackages = python3Packages;
   };
 
-  nanum-gothic-coding = callPackage ../data/fonts/nanum-gothic-coding {  };
-
   nbench = callPackage ../tools/misc/nbench { };
 
   netdata = callPackage ../tools/system/netdata {
@@ -16185,6 +16183,8 @@ in
 
   nafees = callPackage ../data/fonts/nafees { };
 
+  nanum-gothic-coding = callPackage ../data/fonts/nanum-gothic-coding {  };
+
   nordic = callPackage ../data/themes/nordic { };
 
   nordic-polar = callPackage ../data/themes/nordic-polar { };
