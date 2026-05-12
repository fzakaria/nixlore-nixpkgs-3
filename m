From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-smali: 1.0.0-unstable-2024-05-05 -> stable-unstable-2026-12-11
Date: Tue, 12 May 2026 04:52:39 +0000
Message-ID: <519255.patch.cc131fa4ca52@nixpkgs.nixlore.dev>
In-Reply-To: <519255@nixpkgs.nixlore.dev>
References: <519255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519255/commits/cc131fa4ca52050884b838ea27a01c42f2115654
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index dacdb965af74..64a72a743039 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2824,10 +2824,10 @@
   };
 
   smali = {
-    version = "1.0.0-unstable-2024-05-05";
+    version = "stable-unstable-2026-12-11";
     url = "github:amaanq/tree-sitter-smali";
-    rev = "fdfa6a1febc43c7467aa7e937b87b607956f2346";
-    hash = "sha256-S0U6Xuntz16DrpYwSqMQu8Cu7UuD/JufHUxIHv826yw=";
+    rev = "cdf4fd71a6e24cc1da5b1061420f2489fc9e8ff3";
+    hash = "sha256-/xHyhOxAmsRaUe1VSOsmPmEgthE3JJQe9lev+XM88S8=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
