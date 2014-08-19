From: "Ryan Newton" <rrnewton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manticore: Remove name from description
Date: Tue, 19 Aug 2014 06:39:53 +0000
Message-ID: <3667.patch.e59a29df13d0@nixpkgs.nixlore.dev>
In-Reply-To: <3667@nixpkgs.nixlore.dev>
References: <3667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3667/commits/e59a29df13d04fb30180021ff69ae2978658b625
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/manticore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/manticore/default.nix b/pkgs/development/compilers/manticore/default.nix
index a954591de44e..983f86531dc9 100644
--- a/pkgs/development/compilers/manticore/default.nix
+++ b/pkgs/development/compilers/manticore/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   inherit stdenv coreutils autoconf automake smlnj;
 
   meta = {
-    description = "Manticore: a parallel, pure variant of Standard ML";
+    description = "a parallel, pure variant of Standard ML";
 
     longDescription = '' 
       Manticore is a high-level parallel programming language aimed at
