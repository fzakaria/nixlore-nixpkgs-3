From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] Update JDK 8 to update 72 build 02
Date: Mon, 16 Nov 2015 15:26:26 +0000
Message-ID: <11066.patch.aba3b156c789@nixpkgs.nixlore.dev>
In-Reply-To: <11066@nixpkgs.nixlore.dev>
References: <11066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11066/commits/aba3b156c789f59a9f9adf75543d8aeac8b01c1f
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jdk/jdk8-solaris.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/jdk/jdk8-solaris.nix b/pkgs/development/compilers/jdk/jdk8-solaris.nix
index ffe3473dad85..8efaa28c4a35 100644
--- a/pkgs/development/compilers/jdk/jdk8-solaris.nix
+++ b/pkgs/development/compilers/jdk/jdk8-solaris.nix
@@ -5,14 +5,14 @@
 
 let
 
-  update = "66";
+  update = "72";
 
   build = "02";
 
   # Find new versions at: https://jdk8.java.net/download.html
   x64 = fetchurl {
-    url  = http://www.java.net/download/jdk8u66/archive/b02/binaries/jdk-8u66-ea-bin-b02-solaris-x64-28_jul_2015.tar.gz;
-    md5  = "823e1d184da9021bf1a4704c0b66499b";
+    url  = http://www.java.net/download/jdk8u72/archive/b02/binaries/jdk-8u72-ea-bin-b02-solaris-x64-13_oct_2015.tar.gz;
+    md5  = "8d47d5e758e20facc552b1d88361650d";
   };
 
 in
