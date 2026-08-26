From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-glimmer-typescript: 0-unstable-2025-04-01 -> 0.3.1-unstable-2026-12-16
Date: Wed, 26 Aug 2026 06:55:50 +0000
Message-ID: <556649.patch.a6bb355768c5@nixpkgs.nixlore.dev>
In-Reply-To: <556649@nixpkgs.nixlore.dev>
References: <556649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556649/commits/a6bb355768c51d7421a15dadf4d42ee99720a5db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..01dbe48852b7 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1022,10 +1022,10 @@
   };
 
   glimmer-typescript = {
-    version = "0-unstable-2025-04-01";
+    version = "0.3.1-unstable-2026-12-16";
     url = "github:ember-tooling/tree-sitter-glimmer-typescript";
-    rev = "12d98944c1d5077b957cbdb90d663a7c4d50118c";
-    hash = "sha256-3cJI6vcbU62kUIhphprNeAl9RyY9TThrzVeArdLfxnI=";
+    rev = "d4485f6d69392428cd8bbb4cbc035ddea5520ad5";
+    hash = "sha256-/Iy+nWYtiSXhwZBL1RD1eqYFyTvA0M4MxC3DCzDZVsw=";
     meta.license = lib.licenses.mit;
   };
 
