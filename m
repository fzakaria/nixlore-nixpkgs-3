From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-c-sharp: 0.23.5 -> 0.25.2
Date: Wed, 18 Nov 2026 20:03:04 +0000
Message-ID: <590052.patch.d426f18d2e11@nixpkgs.nixlore.dev>
In-Reply-To: <590052@nixpkgs.nixlore.dev>
References: <590052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590052/commits/d426f18d2e11cdf7d1d8fc6ed3a9257b89653ff4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 368abe54891f..cd94d54c75df 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -211,9 +211,9 @@
   };
 
   c-sharp = {
-    version = "0.23.5";
+    version = "0.25.2";
     url = "github:tree-sitter/tree-sitter-c-sharp";
-    hash = "sha256-N5AAlwQFGGi47cj0m7Te08bA486gwY6NBOx4Qcy4lpo=";
+    hash = "sha256-GlLMW2+cpNOn18O/gDqGaB2cqkGjE+DOqJ3qhlHHzOw=";
     meta = {
       license = lib.licenses.mit;
     };
