From: "Pavan Rikhi" <pavan.rikhi+agit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocaml lablgtkmathview: mark as broken
Date: Wed, 07 Jan 2015 12:26:10 +0000
Message-ID: <5621.patch.5a228d4b4c09@nixpkgs.nixlore.dev>
In-Reply-To: <5621@nixpkgs.nixlore.dev>
References: <5621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5621/commits/5a228d4b4c09c3527f72c8841af1dff631f038eb
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lablgtkmathview/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/lablgtkmathview/default.nix b/pkgs/development/ocaml-modules/lablgtkmathview/default.nix
index 333e86fa3fe9..299d4972f02c 100644
--- a/pkgs/development/ocaml-modules/lablgtkmathview/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtkmathview/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation {
     description = "OCaml bindings for gtkmathview";
     license = stdenv.lib.licenses.lgpl2Plus;
     maintainers = [ stdenv.lib.maintainers.roconnor ];
+    broken = true;
   };
 }
