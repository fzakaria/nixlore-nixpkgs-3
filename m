From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneko: 1.2.5 -> 2.0b
Date: Fri, 09 Mar 2018 12:15:23 +0000
Message-ID: <36633.patch.a94733b56d2e@nixpkgs.nixlore.dev>
In-Reply-To: <36633@nixpkgs.nixlore.dev>
References: <36633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36633/commits/a94733b56d2e120dbff246beaac646f40e325d00
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b/bin/oneko -h` got 0 exit code
- ran `/nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b/bin/oneko -h` and found version 2.0b
- found 2.0b in filename of file in /nix/store/pilvgigv4bhwcn6viy3cl9w6gl8kmcsy-oneko-2.0b
---
 pkgs/applications/misc/oneko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
index 4655b059b339..02893694456e 100644
--- a/pkgs/applications/misc/oneko/default.nix
+++ b/pkgs/applications/misc/oneko/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   version = "1.2.sakura.5";
-  vname = "1.2.5";
+  vname = "2.0b";
   name = "oneko-${vname}";
   src = fetchurl {
     url = "http://www.daidouji.com/oneko/distfiles/oneko-${version}.tar.gz";
-    sha256 = "2c2e05f1241e9b76f54475b5577cd4fb6670de058218d04a741a04ebd4a2b22f";
+    sha256 = "0bxjlbafn10sfi5d06420pg70rpvsiy5gdbm8kspd6qy4kqhabic";
   };
   buildInputs = [ xorg.imake xorg.gccmakedep x11 ];
   
