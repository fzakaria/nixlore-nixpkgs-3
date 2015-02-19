From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: 0.3.5 -> 0.3.6
Date: Thu, 19 Feb 2015 08:08:07 +0000
Message-ID: <6450.patch.66097d8f4f8f@nixpkgs.nixlore.dev>
In-Reply-To: <6450@nixpkgs.nixlore.dev>
References: <6450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6450/commits/66097d8f4f8f8da9257075926c1f5c69d15b0053
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/0.3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/0.3.nix b/pkgs/development/compilers/julia/0.3.nix
index fe685dae7473..9f216c7207fc 100644
--- a/pkgs/development/compilers/julia/0.3.nix
+++ b/pkgs/development/compilers/julia/0.3.nix
@@ -11,7 +11,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "julia";
-  version = "0.3.5";
+  version = "0.3.6";
   name = "${pname}-${version}";
 
   dsfmt_ver = "2.2";
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = "git://github.com/JuliaLang/julia.git";
     rev = "refs/tags/v${version}";
-    md5 = "abdee0e64f8e9ae3d96e37734e2db40a";
+    md5 = "d28e8f428485219f756d80c011d5dd32";
     name = "julia-git-v${version}";
   };
 
