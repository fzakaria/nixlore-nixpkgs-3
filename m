From: "Sean Leather" <sean.leather@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] closure-compiler: 20150315 -> 20150609
Date: Tue, 21 Jul 2015 09:38:16 +0000
Message-ID: <8917.patch.b9f4c3b98182@nixpkgs.nixlore.dev>
In-Reply-To: <8917@nixpkgs.nixlore.dev>
References: <8917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8917/commits/b9f4c3b981828827806e31716e689268d4d40fc0
X-GitHub-Login: spl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/closure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/closure/default.nix b/pkgs/development/compilers/closure/default.nix
index 2135e75a07ac..9d9eb42b0649 100644
--- a/pkgs/development/compilers/closure/default.nix
+++ b/pkgs/development/compilers/closure/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "closure-compiler-${version}";
-  version = "20150315";
+  version = "20150609";
 
   src = fetchurl {
     url = "http://dl.google.com/closure-compiler/compiler-${version}.tar.gz";
-    sha256 = "1vzwyhpqbrndg7mri81f1b2yi8cshw5pghvdda9vdxgq465sa52f";
+    sha256 = "0347j50kg41agrvpb29vp69ra912ljhp206z9kbrk84lxpmx19rp";
   };
 
   phases = [ "installPhase" ];
