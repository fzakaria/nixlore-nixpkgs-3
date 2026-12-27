From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-swift: 0.7.4 -> 0.7.5
Date: Sun, 27 Dec 2026 18:56:02 +0000
Message-ID: <608170.patch.3998bfdcee40@nixpkgs.nixlore.dev>
In-Reply-To: <608170@nixpkgs.nixlore.dev>
References: <608170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608170/commits/3998bfdcee403f5f1763d6a3218d70ae71ce60a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6f9d0f9a6f90..7d41e77a7eed 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3031,9 +3031,9 @@
   };
 
   swift = rec {
-    version = "0.7.4";
+    version = "0.7.5";
     url = "github:alex-pinkus/tree-sitter-swift/${version}-with-generated-files";
-    hash = "sha256-cnC1qVvtkgHSsYsMi9sbH8VGwGckRMTZpMQsdisU3AI=";
+    hash = "sha256-dTJxak3cTxpH5RozQxtGlV6DkCoABC2/hwflHJs2eeQ=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
