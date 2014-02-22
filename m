From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add opam 1.1.1
Date: Sat, 22 Feb 2014 18:09:33 +0000
Message-ID: <1810.patch.83c5d12d4c2b@nixpkgs.nixlore.dev>
In-Reply-To: <1810@nixpkgs.nixlore.dev>
References: <1810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1810/commits/83c5d12d4c2b895941fe4e41b8dce7f50cb07b4b
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/1.1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/opam/1.1.nix b/pkgs/development/tools/ocaml/opam/1.1.nix
index c5093db107d0..2c71f8ba49f5 100644
--- a/pkgs/development/tools/ocaml/opam/1.1.nix
+++ b/pkgs/development/tools/ocaml/opam/1.1.nix
@@ -30,13 +30,13 @@ let
       sha256 = "5421559aa12b4debffef947f7e1039c22e9dffd87a4aa68445a687a20764ae81";
     };
     opam = fetchurl {
-      url = "https://github.com/ocaml/opam/archive/1.1.0.zip";
-      sha256 = "38a5edc1428f9e8e0d13e7017c97e1614dd651b75b4c234c80ff22f103d38bf7";
+      url = "https://github.com/ocaml/opam/archive/1.1.1.zip";
+      sha256 = "9c69eeb448af5a38950b2664446401ce240b9f028e0b4d26b6ac1a96938a5f03";
     };
   };
 in
 stdenv.mkDerivation rec {
-  name = "opam-1.1.0";
+  name = "opam-1.1.1";
 
   buildInputs = [unzip curl ncurses ocaml];
 
