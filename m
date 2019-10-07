From: "Marco Maggesi" <1809783+maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix reference to maintainer
Date: Mon, 07 Oct 2019 15:15:09 +0000
Message-ID: <70641.patch.b23ce210ecc4@nixpkgs.nixlore.dev>
In-Reply-To: <70641@nixpkgs.nixlore.dev>
References: <70641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70641/commits/b23ce210ecc48e52552e08f543cda6e3a0c21025
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
index 82e6342a34a6..3086558e3eb6 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -19,7 +19,7 @@ buildDunePackage rec {
     description = "OCaml bindings for libssl ";
     license = "LGPL+link exception";
     maintainers = [
-      stdenv.lib.maintainers.maggesi
+      lib.maintainers.maggesi
     ];
   };
 }
