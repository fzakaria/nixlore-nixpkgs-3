From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlformat: fix homepage attribute
Date: Sun, 24 May 2020 18:19:27 +0000
Message-ID: <88799.patch.569a33d8be15@nixpkgs.nixlore.dev>
In-Reply-To: <88799@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799/commits/569a33d8be15af03700803912e52d7befc4c0f67
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocamlformat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index a2e4a9286cfa..d56ab6d61819 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -24,7 +24,7 @@ let
       inherit version useDune2 buildInputs;
 
       meta = {
-        inherit (src.meta) homepage;
+        homepage = "https://github.com/ocaml-ppx/ocamlformat";
         description = "Auto-formatter for OCaml code";
         maintainers = [ lib.maintainers.Zimmi48 lib.maintainers.marsam ];
         license = lib.licenses.mit;
