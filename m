From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc(haskell): Remove pesky tabs in code snippets.
Date: Sat, 04 Jun 2016 22:33:43 +0000
Message-ID: <15989.patch.3adf86eed6fc@nixpkgs.nixlore.dev>
In-Reply-To: <15989@nixpkgs.nixlore.dev>
References: <15989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15989/commits/3adf86eed6fcfc1baaba46e3052863876f0a91f7
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
index cdabcbe0379d..2ddec0d9aba4 100644
--- a/doc/languages-frameworks/haskell.md
+++ b/doc/languages-frameworks/haskell.md
@@ -389,10 +389,10 @@ in `stack.yaml` (only works with Stack >= 1.1.3):
 
     let R = pkgs.R.override { enableStrictBarrier = true; };
     in
-	haskell.lib.buildStackProject {
+    haskell.lib.buildStackProject {
       name = "HaskellR";
-	  buildInputs = [ R zeromq zlib ];
-	  inherit ghc;
+      buildInputs = [ R zeromq zlib ];
+      inherit ghc;
     }
 
 [stack-nix-doc]: http://docs.haskellstack.org/en/stable/nix_integration.html
