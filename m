From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.10.29 -> 2026.12.10
Date: Thu, 12 Nov 2026 15:50:37 +0000
Message-ID: <587248.patch.ed6310944676@nixpkgs.nixlore.dev>
In-Reply-To: <587248@nixpkgs.nixlore.dev>
References: <587248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587248/commits/ed631094467614e65c98c63b40f9280d7c8dc545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..3affbf838b06 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2935,9 +2935,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.10.29";
+    version = "2026.12.10";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-FfVUU9S6R54tAt4r8P5sC87Kjr5c6ybOshZhquKMYXs=";
+    hash = "sha256-8YDswwOAwueIrbPoHkKzFUNjS5BbsPZkR1fjFaSaEO4=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [
