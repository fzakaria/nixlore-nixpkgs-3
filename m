From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Fix comments from Anil
Date: Tue, 17 Dec 2013 22:22:53 +0000
Message-ID: <1393.patch.96639724f571@nixpkgs.nixlore.dev>
In-Reply-To: <1393@nixpkgs.nixlore.dev>
References: <1393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1393/commits/96639724f571c17759c1dd1518ded79424bd69ee
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/1.1.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/opam/1.1.0.nix b/pkgs/development/tools/ocaml/opam/1.1.0.nix
index 986817855cf5..c51f155d7ffb 100644
--- a/pkgs/development/tools/ocaml/opam/1.1.0.nix
+++ b/pkgs/development/tools/ocaml/opam/1.1.0.nix
@@ -27,7 +27,7 @@ let
       sha256 = "5421559aa12b4debffef947f7e1039c22e9dffd87a4aa68445a687a20764ae81";
     };
     opam = fetchurl {
-      url = "https://github.com/OCamlPro/opam/archive/1.1.0.zip";
+      url = "https://github.com/ocaml/opam/archive/1.1.0.zip";
       sha256 = "38a5edc1428f9e8e0d13e7017c97e1614dd651b75b4c234c80ff22f103d38bf7";
     };
   };
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     maintainers = stdenv.lib.maintainers.orbitz;
-    description = "A package manager for ocaml";
+    description = "A package manager for OCaml";
     platforms   = stdenv.lib.platforms.all;
   };
 }
