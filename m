From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add spaces around list in mozart to fix evaluation
Date: Mon, 10 Nov 2014 10:51:49 +0000
Message-ID: <4920.patch.da42a65e5c03@nixpkgs.nixlore.dev>
In-Reply-To: <4920@nixpkgs.nixlore.dev>
References: <4920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4920/commits/da42a65e5c03ffa3f9b1adb5c0fe59bc58d946d5
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mozart/binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mozart/binary.nix b/pkgs/development/compilers/mozart/binary.nix
index f8f19e599539..a42a7e8aca22 100644
--- a/pkgs/development/compilers/mozart/binary.nix
+++ b/pkgs/development/compilers/mozart/binary.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   };
 
   libPath = stdenv.lib.makeLibraryPath
-    [stdenv.gcc.gcc emacs tk tcl boost gmp];
+    [ stdenv.gcc.gcc emacs tk tcl boost gmp ];
 
   builder = ./builder.sh;
 
