From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vhdl: 2.0.3-unstable-2026-10-24 -> 2.1.1-unstable-2026-12-12
Date: Mon, 23 Nov 2026 22:39:39 +0000
Message-ID: <592308.patch.24b9a62d7fe2@nixpkgs.nixlore.dev>
In-Reply-To: <592308@nixpkgs.nixlore.dev>
References: <592308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592308/commits/24b9a62d7fe2b549325d995cc48d54bc8435fac5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..6043f5b9a3f5 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3422,10 +3422,10 @@
   };
 
   vhdl = {
-    version = "2.0.3-unstable-2026-10-24";
+    version = "2.1.1-unstable-2026-12-12";
     url = "github:jpt13653903/tree-sitter-vhdl";
-    rev = "0d5d60b269c7f9861c2bada7cef58fe62e6e7879";
-    hash = "sha256-wBmJlUFjK1E2nDdz3S+lm3QzVIStRfV2/LIXPiqsGFY=";
+    rev = "2c1f70a3d2fdfb5828fb87d11df58822a1d642bd";
+    hash = "sha256-4MUbE3sKOndeBRT0G1t9QlaZvLw5I9/7220NZ/cKLuc=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
