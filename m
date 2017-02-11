From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] agate-dbf: 0.1.0 -> 0.2.0
Date: Sat, 11 Feb 2017 23:49:37 +0000
Message-ID: <22689.patch.8de0518bd200@nixpkgs.nixlore.dev>
In-Reply-To: <22689@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689/commits/8de0518bd200aaf7a45a9f2759b3e55cc5fda182
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 761a5922b62f..6cc74c0bf56e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -118,8 +118,7 @@ in {
   };
 
   agate-dbf = buildPythonPackage rec {
-    name = "agate-dbf-0.1.0";
-    disabled = isPy3k;
+    name = "agate-dbf-0.2.0";
 
     meta = {
       description = "Adds read support for dbf files to agate";
@@ -132,7 +131,7 @@ in {
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/a/agate-dbf/${name}.tar.gz";
-      sha256 = "0xzz834lh4xbl342c6wmxqy7ynmsrjp42bsjahfcxhsgq33vzngz";
+      sha256 = "0pkk6m873xpqj77ja6ylmg8v41abpn4bvsqw6mh2hjyd0snw2rh6";
     };
   };
 
