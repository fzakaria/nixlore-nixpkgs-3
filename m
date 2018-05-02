From: "Patrick Hilhorst" <philhorst@science.ru.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gcc8: removed commented gcc7 hash
Date: Wed, 02 May 2018 16:36:33 +0000
Message-ID: <39866.patch.c7a6b3665896@nixpkgs.nixlore.dev>
In-Reply-To: <39866@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866/commits/c7a6b3665896a5bf62c39e35a73988058f0c026f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/8/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
index 9294985d99c7..15b8b99c82f0 100644
--- a/pkgs/development/compilers/gcc/8/default.nix
+++ b/pkgs/development/compilers/gcc/8/default.nix
@@ -183,7 +183,6 @@ stdenv.mkDerivation ({
 
   src = fetchurl {
     url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
-    /* sha256 = "0p71bij6bfhzyrs8676a8jmpjsfz392s2rg862sdnsk30jpacb43"; */
     sha256 = "0lxil8x0jjx7zbf90cy1rli650akaa6hpk8wk8s62vk2jbwnc60x";
   };
 
