From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/CODEOWNERS: add ryantm to Haskell
Date: Sat, 21 Jul 2018 14:51:52 +0000
Message-ID: <43894.patch.8d3c12d9c38e@nixpkgs.nixlore.dev>
In-Reply-To: <43894@nixpkgs.nixlore.dev>
References: <43894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43894/commits/8d3c12d9c38e326f1c473612a87c2597bb35ce46
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 5fad9f300132..efeb1f40826e 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -52,11 +52,11 @@
 /doc/languages-frameworks/python.md     @FRidh
 
 # Haskell
-/pkgs/development/compilers/ghc                       @peti
-/pkgs/development/haskell-modules                     @peti
-/pkgs/development/haskell-modules/default.nix         @peti
-/pkgs/development/haskell-modules/generic-builder.nix @peti
-/pkgs/development/haskell-modules/hoogle.nix          @peti
+/pkgs/development/compilers/ghc                       @peti @ryantm
+/pkgs/development/haskell-modules                     @peti @ryantm
+/pkgs/development/haskell-modules/default.nix         @peti @ryantm
+/pkgs/development/haskell-modules/generic-builder.nix @peti @ryantm
+/pkgs/development/haskell-modules/hoogle.nix          @peti @ryantm
 
 # R
 /pkgs/applications/science/math/R   @peti
