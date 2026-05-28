From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-unison: 2.1.3-unstable-2026-02-27 -> test-202601281012-unstable-2026-12-20
Date: Thu, 28 May 2026 23:20:07 +0000
Message-ID: <525384.patch.8932357e8d06@nixpkgs.nixlore.dev>
In-Reply-To: <525384@nixpkgs.nixlore.dev>
References: <525384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525384/commits/8932357e8d064793f5c4448cf87cfe3f3e7dd889
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..357d7fcd0d1e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3336,10 +3336,10 @@
   };
 
   unison = {
-    version = "2.1.3-unstable-2026-02-27";
+    version = "test-202601281012-unstable-2026-12-20";
     url = "github:kylegoetz/tree-sitter-unison";
-    rev = "10365cc70ab2b2de85ea7ab35cf6b7636c36ce8b";
-    hash = "sha256-l6X2x5lGlUhyf6Pr6lWd4aWacz7vmvtHVyM4qqPO8zg=";
+    rev = "b08375429ed3a226fd9ed2376c59960bfd3d70b5";
+    hash = "sha256-qIS81G9IP8bN2P7mIdhhCjGmlam0WGhm0DkVeXnc0nc=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
