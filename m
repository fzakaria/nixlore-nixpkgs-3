From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-pod: 1.0.0-unstable-2026-03-23 -> 1.1.0-unstable-2026-12-20
Date: Wed, 13 May 2026 02:17:10 +0000
Message-ID: <519618.patch.26579d204d1a@nixpkgs.nixlore.dev>
In-Reply-To: <519618@nixpkgs.nixlore.dev>
References: <519618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519618/commits/26579d204d1ad343c96716fb03751acb845b27d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6f9d0f9a6f90..4658cbe6e370 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2351,10 +2351,10 @@
   };
 
   pod = {
-    version = "1.0.0-unstable-2026-03-23";
+    version = "1.1.0-unstable-2026-12-20";
     url = "github:tree-sitter-perl/tree-sitter-pod/release";
-    rev = "3f15a3f11b422753fbf985190dceacb4bbf80ecf";
-    hash = "sha256-Yu6sK+tGtFVgAZUE3pfoMLzMNwxQQuQu/ZtrM45tNHs=";
+    rev = "cc3a19e85697a2b1781a2b7ab2667b5aa343b8b8";
+    hash = "sha256-oLSEZCneBMyslVSq99eIQQfthhlm4dJhFYzajM/xUfc=";
 
     meta = {
       license = lib.licenses.artistic2;
