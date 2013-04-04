From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/85] Setting the stdenv compiler to gcc 4.7.
Date: Thu, 04 Apr 2013 13:57:21 +0000
Message-ID: <444.patch.601b69a21876@nixpkgs.nixlore.dev>
In-Reply-To: <444@nixpkgs.nixlore.dev>
References: <444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444/commits/601b69a21876b856d8e98da8de71e7704a785645
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8bda7883334..b53609666f12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1884,7 +1884,7 @@ let
 
   gambit = callPackage ../development/compilers/gambit { };
 
-  gcc = gcc46;
+  gcc = gcc47;
 
   gcc295 = wrapGCC (import ../development/compilers/gcc/2.95 {
     inherit fetchurl stdenv noSysDirs;
