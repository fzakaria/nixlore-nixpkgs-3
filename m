From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] tree-sitter-grammars.tree-sitter-markdown-inline: 0.5.3 -> 0.5.4
Date: Thu, 26 Nov 2026 14:41:56 +0000
Message-ID: <593662.patch.ff8f7cef8c01@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/ff8f7cef8c016a7486be3d56f90bfc81590237f3
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144156.AAfpRoI3Doo1lDj1x4M7YRr_S77urVqTvgsYyCxD1XE@z>

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 9ec9348cb11b..6db23e3c89ed 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1860,9 +1860,9 @@
 
   markdown-inline = {
     language = "markdown_inline";
-    version = "0.5.3";
+    version = "0.5.4";
     url = "github:tree-sitter-grammars/tree-sitter-markdown";
-    hash = "sha256-WUVN7+lzDI+VC5PuJjhHiS4JpVr1x0Ic30i2tVrI6W8=";
+    hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
     location = "tree-sitter-markdown-inline";
     meta = {
       license = lib.licenses.mit;
