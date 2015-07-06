From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-text: 0.6 -> 0.7.1
Date: Mon, 06 Jul 2015 23:00:54 +0000
Message-ID: <8669.patch.c465170662f9@nixpkgs.nixlore.dev>
In-Reply-To: <8669@nixpkgs.nixlore.dev>
References: <8669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8669/commits/c465170662f99cb0010d7df496d2e55bd0f6479c
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-text/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-text/default.nix b/pkgs/development/ocaml-modules/ocaml-text/default.nix
index c82785e4aa94..8bbf08e3c74a 100644
--- a/pkgs/development/ocaml-modules/ocaml-text/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-text/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, libiconv, ocaml, findlib, ncurses}:
 
 stdenv.mkDerivation {
-  name = "ocaml-text-0.6";
+  name = "ocaml-text-0.7.1";
 
   src = fetchurl {
-    url = https://forge.ocamlcore.org/frs/download.php/937/ocaml-text-0.6.tar.gz;
-    sha256 = "0j8gaak0ajnlmn8knvfygqwwzs7awjv5rfn5cbj6qxqbxhjd5m6g";
+    url = "https://github.com/vbmithr/ocaml-text/archive/0.7.1.tar.gz";
+    sha256 = "0dn096q9gjfj7ibj237mb7lq0742a760zawka6i064qns727qwrg";
   };
 
   buildInputs = [ocaml findlib ncurses libiconv];
