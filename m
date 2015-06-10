From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Updated license field to be more accurate
Date: Wed, 10 Jun 2015 15:49:27 +0000
Message-ID: <8271.patch.7432322e8da3@nixpkgs.nixlore.dev>
In-Reply-To: <8271@nixpkgs.nixlore.dev>
References: <8271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8271/commits/7432322e8da3e21c17c7796a8039368e56fc3c22
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bitstring/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index a7c5a16fa329..4b8188d28394 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "The ocaml-bitstring project adds Erlang-style bitstrings and matching over bitstrings as a syntax extension and library for OCaml.";
     homepage = http://code.google.com/p/bitstring/;
-    license = licenses.lgpl21;
+    license = licenses.lgpl21Plus;
     platforms = ocaml.meta.platforms;
   };
 }
