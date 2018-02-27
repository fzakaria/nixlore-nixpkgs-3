From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxc: 3.0.1 -> 4.0.4
Date: Tue, 27 Feb 2018 05:48:49 +0000
Message-ID: <35821.patch.f01638351529@nixpkgs.nixlore.dev>
In-Reply-To: <35821@nixpkgs.nixlore.dev>
References: <35821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35821/commits/f01638351529fdc6521dc982d71b26b74516215d
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 4.0.4 with grep in /nix/store/cjycf1wx5a5l22a9kwhpnnh2h9i7pahk-libxc-4.0.4
- found 4.0.4 in filename of file in /nix/store/cjycf1wx5a5l22a9kwhpnnh2h9i7pahk-libxc-4.0.4

cc "@markuskowa"
---
 pkgs/development/libraries/libxc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxc/default.nix b/pkgs/development/libraries/libxc/default.nix
index 67ec3b57fa77..a2c382ee5b14 100644
--- a/pkgs/development/libraries/libxc/default.nix
+++ b/pkgs/development/libraries/libxc/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, gfortran, perl }:
 
 let
-  version = "3.0.1";
+  version = "4.0.4";
 
 in stdenv.mkDerivation {
   name = "libxc-${version}";
   src = fetchurl {
     url = "http://www.tddft.org/programs/octopus/down.php?file=libxc/${version}/libxc-${version}.tar.gz";
-    sha256 = "1xyac89yx03vm86rvk07ps1d39xss3amw46a1k53mv30mgr94rl3";
+    sha256 = "1l43wcxn51ivy5wzdwfvvhim6vql82rw8fy5wk6s0p54xikhsgzn";
   };
 
   buildInputs = [ gfortran ];
