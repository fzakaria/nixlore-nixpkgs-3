From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Make maintainers a list
Date: Tue, 17 Dec 2013 22:22:54 +0000
Message-ID: <1393.patch.866890a10c2d@nixpkgs.nixlore.dev>
In-Reply-To: <1393@nixpkgs.nixlore.dev>
References: <1393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1393/commits/866890a10c2d06214f02c44b951b3122864b6c9b
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/1.1.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/opam/1.1.0.nix b/pkgs/development/tools/ocaml/opam/1.1.0.nix
index c51f155d7ffb..c4e315054e8d 100644
--- a/pkgs/development/tools/ocaml/opam/1.1.0.nix
+++ b/pkgs/development/tools/ocaml/opam/1.1.0.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   doCheck = false;
 
   meta = {
-    maintainers = stdenv.lib.maintainers.orbitz;
+    maintainers = [stdenv.lib.maintainers.orbitz];
     description = "A package manager for OCaml";
     platforms   = stdenv.lib.platforms.all;
   };
