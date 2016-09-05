From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/language-frameworks/haskell.md: typo in code example.
Date: Mon, 05 Sep 2016 10:23:23 +0000
Message-ID: <18313.patch.467a9a187d7f@nixpkgs.nixlore.dev>
In-Reply-To: <18313@nixpkgs.nixlore.dev>
References: <18313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18313/commits/467a9a187d7fdf9373fcb0b17f829905e56e515f
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
index 18b2fd65f44b..904e3a5069ee 100644
--- a/doc/languages-frameworks/haskell.md
+++ b/doc/languages-frameworks/haskell.md
@@ -383,7 +383,7 @@ You can select a particular GHC version to compile with by setting the
 Stack choose what GHC version it wants based on the snapshot specified
 in `stack.yaml` (only works with Stack >= 1.1.3):
 
-    {nixpkgs ? import <nixpkgs> { }, ghc ? nixpkgs.ghc}
+    {nixpkgs ? import <nixpkgs> { }, ghc ? nixpkgs.ghc}:
 
     with nixpkgs;
 
