From: "Svend Sorensen" <svend@ciffer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update librecad2 package to 2.0.8
Date: Tue, 25 Aug 2015 03:52:14 +0000
Message-ID: <9433.patch.819e22f0baa6@nixpkgs.nixlore.dev>
In-Reply-To: <9433@nixpkgs.nixlore.dev>
References: <9433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9433/commits/819e22f0baa670e6f228d511f522bfff931ba482
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/librecad/2.0.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/librecad/2.0.nix b/pkgs/applications/misc/librecad/2.0.nix
index b8419d32fedb..f59c6810191b 100644
--- a/pkgs/applications/misc/librecad/2.0.nix
+++ b/pkgs/applications/misc/librecad/2.0.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, qt4, muparser, which, boost, pkgconfig }:
 
 stdenv.mkDerivation {
-  name = "librecad-2.0.7";
+  name = "librecad-2.0.8";
 
   src = fetchurl {
-    url = https://github.com/LibreCAD/LibreCAD/tarball/2.0.7;
-    name = "librecad-2.0.7.tar.gz";
-    sha256 = "0r6d7fk9jl8368rbxzk9rwv0mciw28hlv77z29jf36amc42n6z4d";
+    url = https://github.com/LibreCAD/LibreCAD/tarball/2.0.8;
+    name = "librecad-2.0.8.tar.gz";
+    sha256 = "ec13e47f3c960ae716040a16da0b688c58cd85e63f7c17cd44afc5bf73b01b84";
   };
 
   patchPhase = ''
