From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.ocsigen-dune-rules: fix source hash
Date: Mon, 14 Dec 2026 06:27:50 +0000
Message-ID: <602211.patch.7bbf3e778e2a@nixpkgs.nixlore.dev>
In-Reply-To: <602211@nixpkgs.nixlore.dev>
References: <602211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602211/commits/7bbf3e778e2aa91eec48fe8335578395c90f7fbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc5708ce11a18e8eb12682cae0b88d035a24407c)
---
 pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix b/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix
index 3e2018aa4bd5..2f85831075d4 100644
--- a/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ocsigen/ocsigen-dune-rules/releases/download/${finalAttrs.version}/ocsigen-dune-rules-${finalAttrs.version}.tbz";
-    hash = "sha256-WxyHYSIESGHeqSOeut3X14kRFd2jz1o34qtBe9bI3bo=";
+    hash = "sha256-GZMvy5irs+36EkQdYKrO3GPcOwnc9c/E5RndzlKTdO4=";
   };
 
   buildInputs = [ cmdliner ];
