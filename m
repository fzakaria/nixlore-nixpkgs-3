From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] Update JDK 8 to update 66 build 02
Date: Mon, 16 Nov 2015 15:26:25 +0000
Message-ID: <11066.patch.357c4ded802b@nixpkgs.nixlore.dev>
In-Reply-To: <11066@nixpkgs.nixlore.dev>
References: <11066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11066/commits/357c4ded802b2ac4f20d5e1b280bbc91be0deb3c
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jdk/jdk8-solaris.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/jdk/jdk8-solaris.nix b/pkgs/development/compilers/jdk/jdk8-solaris.nix
index 53f81471f173..ffe3473dad85 100644
--- a/pkgs/development/compilers/jdk/jdk8-solaris.nix
+++ b/pkgs/development/compilers/jdk/jdk8-solaris.nix
@@ -5,14 +5,14 @@
 
 let
 
-  update = "40";
+  update = "66";
 
-  build = "17";
+  build = "02";
 
   # Find new versions at: https://jdk8.java.net/download.html
   x64 = fetchurl {
-    url  = http://www.java.net/download/jdk8u40/archive/b17/binaries/jdk-8u40-ea-bin-b17-solaris-x64-02_dec_2014.tar.gz;
-    md5  = "ee360796cf6562e5d65d5750044d9420";
+    url  = http://www.java.net/download/jdk8u66/archive/b02/binaries/jdk-8u66-ea-bin-b02-solaris-x64-28_jul_2015.tar.gz;
+    md5  = "823e1d184da9021bf1a4704c0b66499b";
   };
 
 in
