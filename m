From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-matlab: 1.3.1-unstable-2026-08-26 -> 1.3.6-unstable-2026-12-25
Date: Wed, 11 Nov 2026 15:05:25 +0000
Message-ID: <586761.patch.fdeb87b01518@nixpkgs.nixlore.dev>
In-Reply-To: <586761@nixpkgs.nixlore.dev>
References: <586761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586761/commits/fdeb87b015189a55a01f1533dbe7531171e00bd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..b17cd22995f8 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1870,10 +1870,10 @@
   };
 
   matlab = {
-    version = "1.3.1-unstable-2026-08-26";
+    version = "1.3.6-unstable-2026-12-25";
     url = "github:acristoffers/tree-sitter-matlab";
-    rev = "f03d0347acd8bb05d4edd8c845ac1718729e1fad";
-    hash = "sha256-WfBh8/wWfpUFjH/VdGuVqWDGrvmvmFRW7lTbMCjWJ6U=";
+    rev = "057bdcc339a102c17e6fe33573e098fa46ffd49e";
+    hash = "sha256-wKIxsoxjanKDZY3kETznKUSL2dC9ckfNof5dnb8sRFQ=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
