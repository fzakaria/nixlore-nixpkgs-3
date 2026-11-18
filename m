From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-c-sharp: 0.23.5 -> 0.25.0
Date: Wed, 18 Nov 2026 20:03:04 +0000
Message-ID: <590052.patch.42177594edf4@nixpkgs.nixlore.dev>
In-Reply-To: <590052@nixpkgs.nixlore.dev>
References: <590052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590052/commits/42177594edf4c0fcaf2506de57aa3ec52e21bf41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..74784599a972 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -211,9 +211,9 @@
   };
 
   c-sharp = {
-    version = "0.23.5";
+    version = "0.25.0";
     url = "github:tree-sitter/tree-sitter-c-sharp";
-    hash = "sha256-N5AAlwQFGGi47cj0m7Te08bA486gwY6NBOx4Qcy4lpo=";
+    hash = "sha256-9uLuI5EwUSyMRPqpyGUkqSIS5OkNZLXYQ3+6v3W+5/s=";
     meta = {
       license = lib.licenses.mit;
     };
