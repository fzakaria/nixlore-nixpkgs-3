From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.labltk: add meta.maintainers
Date: Sun, 22 Jul 2018 10:03:07 +0000
Message-ID: <43963.patch.6a45638291d8@nixpkgs.nixlore.dev>
In-Reply-To: <43963@nixpkgs.nixlore.dev>
References: <43963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43963/commits/6a45638291d8772371227f772b78d6fbaf52e7a4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/labltk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
index cfac28c5cf09..10555771feef 100644
--- a/pkgs/development/ocaml-modules/labltk/default.nix
+++ b/pkgs/development/ocaml-modules/labltk/default.nix
@@ -52,5 +52,6 @@ stdenv.mkDerivation rec {
     homepage = "http://labltk.forge.ocamlcore.org/";
     license = stdenv.lib.licenses.lgpl21;
     inherit (ocaml.meta) platforms;
+    maintainers = [ stdenv.lib.maintainers.vbgl ];
   };
 }
