From: =?utf-8?q?David_Cad=C3=A9?= <codename68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ocaml packages for version 4.01.0
Date: Fri, 06 Dec 2013 14:19:23 +0000
Message-ID: <1337.patch.ba2b36a1d77d@nixpkgs.nixlore.dev>
In-Reply-To: <1337@nixpkgs.nixlore.dev>
References: <1337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1337/commits/ba2b36a1d77da26a74ef6be68f185a3019f5126a
X-GitHub-Login: codename68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90b1b6435c1b..b93096f91fd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3009,6 +3009,7 @@ let
   ocamlPackages_3_11_2 = mkOcamlPackages ocaml_3_11_2 pkgs.ocamlPackages_3_11_2;
   ocamlPackages_3_12_1 = mkOcamlPackages ocaml_3_12_1 pkgs.ocamlPackages_3_12_1;
   ocamlPackages_4_00_1 = mkOcamlPackages ocaml_4_00_1 pkgs.ocamlPackages_4_00_1;
+  ocamlPackages_4_01_0 = mkOcamlPackages ocaml_4_01_0 pkgs.ocamlPackages_4_01_0;
 
   ocaml_make = callPackage ../development/ocaml-modules/ocamlmake { };
 
