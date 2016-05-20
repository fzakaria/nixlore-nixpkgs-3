From: "Taylor \"Nekroze\" Lawson" <nekroze.lawson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Corrected description to match contribution guide lines
Date: Fri, 20 May 2016 11:39:24 +0000
Message-ID: <15572.patch.1874e1546148@nixpkgs.nixlore.dev>
In-Reply-To: <15572@nixpkgs.nixlore.dev>
References: <15572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15572/commits/1874e1546148b9d5b2ca15cbd48d3ff1caa18452
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index a3e63924661d..bc61681b253b 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    description = "The LLVM-based D compiler.";
+    description = "The LLVM-based D compiler";
     hompage = https://wiki.dlang.org/LDC;
     downloadPage = https://github.com/ldc-developers/ldc;
     platforms = stdenv.lib.platforms.unix;
