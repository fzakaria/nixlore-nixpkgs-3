From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-nickel: 0.5.0 -> 0.6.0
Date: Sat, 26 Dec 2026 14:03:36 +0000
Message-ID: <607651.patch.7f3603f01ce4@nixpkgs.nixlore.dev>
In-Reply-To: <607651@nixpkgs.nixlore.dev>
References: <607651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607651/commits/7f3603f01ce4da4439b9ea1d817a2b74ef3a7110
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..6f9d0f9a6f90 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1981,9 +1981,9 @@
   };
 
   nickel = {
-    version = "0.5.0";
+    version = "0.6.0";
     url = "github:nickel-lang/tree-sitter-nickel";
-    hash = "sha256-2la/9XxL2dN+rzTotgDXQFz9ktDXQ3Og9svX5Din2zo=";
+    hash = "sha256-dZRoGorgqohPI3QMd6q6zK3Yn8Q2MruxLUJlRSoV4SA=";
     meta = {
       license = lib.licenses.mit;
     };
