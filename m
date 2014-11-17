From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add myself as maintainer for labeled-tree
Date: Mon, 17 Nov 2014 08:46:43 +0000
Message-ID: <5012.patch.c12db21b5482@nixpkgs.nixlore.dev>
In-Reply-To: <5012@nixpkgs.nixlore.dev>
References: <5012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5012/commits/c12db21b54824fbc33c84cd4657ac7fe91aa824f
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/labeled-tree/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/labeled-tree/default.nix b/pkgs/development/libraries/haskell/labeled-tree/default.nix
index dd6ea9e7af31..ef0301ef7739 100644
--- a/pkgs/development/libraries/haskell/labeled-tree/default.nix
+++ b/pkgs/development/libraries/haskell/labeled-tree/default.nix
@@ -10,5 +10,6 @@ cabal.mkDerivation (self: {
     description = "Labeled tree structure";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
+    maintainers = with self.stdenv.lib.maintainers; [ jpbernardy ];
   };
 })
