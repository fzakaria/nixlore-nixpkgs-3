From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ber_metaocaml_003: mark as broken
Date: Mon, 19 Sep 2016 18:31:42 +0000
Message-ID: <18765.patch.3fbc40b377a2@nixpkgs.nixlore.dev>
In-Reply-To: <18765@nixpkgs.nixlore.dev>
References: <18765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18765/commits/3fbc40b377a21df0120c1abcfe4b27926c5e2964
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/ber-metaocaml-003.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml-003.nix b/pkgs/development/compilers/ocaml/ber-metaocaml-003.nix
index 460f769384d6..c95d29326a4e 100644
--- a/pkgs/development/compilers/ocaml/ber-metaocaml-003.nix
+++ b/pkgs/development/compilers/ocaml/ber-metaocaml-003.nix
@@ -67,5 +67,6 @@ stdenv.mkDerivation rec {
       A conservative extension of OCaml with the primitive type of code values,
       and three basic multi-stage expression forms: Brackets, Escape, and Run
     '';
+    broken = true;
   };
 }
