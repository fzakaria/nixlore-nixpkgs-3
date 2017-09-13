From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove Profpatsch from the CODEOWNERS file
Date: Wed, 13 Sep 2017 17:56:01 +0000
Message-ID: <29323.patch.38d89fd4a870@nixpkgs.nixlore.dev>
In-Reply-To: <29323@nixpkgs.nixlore.dev>
References: <29323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29323/commits/38d89fd4a870c29df399b31ffd5beccaae6f6a63
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since CODEOWNERS shall be interpreted as actual ownership (and not just a
mentionbot replacement), I will remove myself again.
---
 .github/CODEOWNERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 4e3ba4ba2f2d..4d0a4c5a61c1 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -26,9 +26,9 @@ doc/languages-frameworks/python.md      @FRidh
 # Haskell
 pkgs/development/compilers/ghc                       @peti
 pkgs/development/haskell-modules                     @peti
-pkgs/development/haskell-modules/default.nix         @Profpatsch @peti
-pkgs/development/haskell-modules/generic-builder.nix @Profpatsch @peti
-pkgs/development/haskell-modules/hoogle.nix          @Profpatsch @peti
+pkgs/development/haskell-modules/default.nix         @peti
+pkgs/development/haskell-modules/generic-builder.nix @peti
+pkgs/development/haskell-modules/hoogle.nix          @peti
 
 # R
 pkgs/applications/science/math/R @peti
