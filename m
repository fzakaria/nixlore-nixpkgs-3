From: "Lancelot SIX" <lancelot@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] pkgs.gdb: 7.10 -> 7.10.1
Date: Sun, 20 Mar 2016 23:43:37 +0000
Message-ID: <14094.patch.bc4bba68ace0@nixpkgs.nixlore.dev>
In-Reply-To: <14094@nixpkgs.nixlore.dev>
References: <14094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14094/commits/bc4bba68ace0d20593a06ab6df17f34a895fe921
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://lists.gnu.org/archive/html/info-gnu/2015-12/msg00003.html

(cherry picked from commit 5aa99f680e71918c58ade6299e06aba3f331c41a)
---
 pkgs/development/tools/misc/gdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index f90fcb817b18..a48ee75c1891 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -8,7 +8,7 @@
 
 let
 
-  basename = "gdb-7.10";
+  basename = "gdb-7.10.1";
 
   # Whether (cross-)building for GNU/Hurd.  This is an approximation since
   # having `stdenv ? cross' doesn't tell us if we're building `crossDrv' and
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnu/gdb/${basename}.tar.xz";
-    sha256 = "1a08c9svaihqmz2mm44il1gwa810gmwkckns8b0y0v3qz52amgby";
+    sha256 = "1mfnjcwnwm5cg4rc9pncs9v356a0bz6ymjyac56mbj6784yjzir5";
   };
 
   # I think python is not a native input, but I leave it
