From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picat: add meta.maintainers
Date: Sun, 22 Oct 2017 20:57:11 +0000
Message-ID: <30699.patch.c918020ed9ae@nixpkgs.nixlore.dev>
In-Reply-To: <30699@nixpkgs.nixlore.dev>
References: <30699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30699/commits/c918020ed9ae90a67a0682b4383e64bf1a7cc276
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                          | 1 +
 pkgs/development/compilers/picat/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 4bb12dcfcc8c..244bd64bbef2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -176,6 +176,7 @@
   dupgit = "Olivier Delhomme <olivier.delhomme@free.fr>";
   dywedir = "Vladyslav M. <dywedir@protonmail.ch>";
   e-user = "Alexander Kahl <nixos@sodosopa.io>";
+  earldouglas = "James Earl Douglas <james@earldouglas.com>";
   ebzzry = "Rommel Martinez <ebzzry@ebzzry.io>";
   edanaher = "Evan Danaher <nixos@edanaher.net>";
   edef = "edef <edef@edef.eu>";
diff --git a/pkgs/development/compilers/picat/default.nix b/pkgs/development/compilers/picat/default.nix
index e86f3869e49a..8ee904a6ed6c 100644
--- a/pkgs/development/compilers/picat/default.nix
+++ b/pkgs/development/compilers/picat/default.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation {
     homepage = http://picat-lang.org/;
     license = stdenv.lib.licenses.mpl20;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.earldouglas ];
   };
 }
