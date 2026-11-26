From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] tree-sitter-grammars.tree-sitter-markdown: 0.5.3 -> 0.5.4
Date: Thu, 26 Nov 2026 14:41:57 +0000
Message-ID: <593662.patch.357cf751e723@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/357cf751e72333cef8fc9ca3a73db5ac4fcfeacb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144157.L33VRCdDYlOuesEd_1O0DnER9o-79qxVeaB1S0TzRzY@z>

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6db23e3c89ed..190bc35aa113 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1849,9 +1849,9 @@
   };
 
   markdown = {
-    version = "0.5.3";
+    version = "0.5.4";
     url = "github:tree-sitter-grammars/tree-sitter-markdown";
-    hash = "sha256-WUVN7+lzDI+VC5PuJjhHiS4JpVr1x0Ic30i2tVrI6W8=";
+    hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
     location = "tree-sitter-markdown";
     meta = {
       license = lib.licenses.mit;
