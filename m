From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-proto: 0-unstable-2026-03-15 -> 0.6.1-unstable-2026-12-22
Date: Fri, 04 Sep 2026 19:55:09 +0000
Message-ID: <559988.patch.6d0be720ae49@nixpkgs.nixlore.dev>
In-Reply-To: <559988@nixpkgs.nixlore.dev>
References: <559988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559988/commits/6d0be720ae4980a050f8bec251a197706862440b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a198f1213dd..0d5657d3fef0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2424,10 +2424,10 @@
   };
 
   proto = {
-    version = "0-unstable-2026-03-15";
+    version = "0.6.1-unstable-2026-12-22";
     url = "github:coder3101/tree-sitter-proto";
-    rev = "d65a18ce7c2242801f702770114ad08056c7f8c9";
-    hash = "sha256-bgrL4IK9sUB5tGoIBdNLGudbFf2OhQYdw0Ub1gM0NL0=";
+    rev = "d3bef82b0049d92d7f2f2b05870ff9b13c7f9eae";
+    hash = "sha256-s8gpTfHRc7XC2FVSvdvJFiubJuBDDnU976QDTTKxwDo=";
     meta = {
       license = lib.licenses.mit;
     };
