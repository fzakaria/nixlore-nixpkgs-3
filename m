From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-php-only: 0.25.1-unstable-2026-10-06 -> 0.26.0-unstable-2026-12-23
Date: Mon, 23 Nov 2026 22:37:43 +0000
Message-ID: <592307.patch.663cd9ddb0cd@nixpkgs.nixlore.dev>
In-Reply-To: <592307@nixpkgs.nixlore.dev>
References: <592307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592307/commits/663cd9ddb0cd222e9299f7af633ebcce5c3692ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..4e85517443a5 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2282,10 +2282,10 @@
   };
 
   php-only = {
-    version = "0.25.1-unstable-2026-10-06";
+    version = "0.26.0-unstable-2026-12-23";
     url = "github:tree-sitter/tree-sitter-php";
-    rev = "58d5643086ae60e93a3746cca648363ee97c8761";
-    hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
+    rev = "5c10d02ee7baab9c3dc3b269707bf8376b332b12";
+    hash = "sha256-vpVxN7NvZLVPoG9V4kBvCAIiQLp5gJWiV9RGUSrazKA=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
