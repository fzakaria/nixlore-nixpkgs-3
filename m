From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove blank line in haskell-packages.nix
Date: Fri, 27 Jul 2012 05:32:38 +0000
Message-ID: <75.patch.a5ec3d71d0b2@nixpkgs.nixlore.dev>
In-Reply-To: <75@nixpkgs.nixlore.dev>
References: <75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75/commits/a5ec3d71d0b2ece5a8a21ece4c3cfbb0037b3f2a
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 1e4016f9ded6..97b1782f6b00 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -626,7 +626,6 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   digestiveFunctors = callPackage ../development/libraries/haskell/digestive-functors {};
 
-
   digestiveFunctorsSnap = callPackage ../development/libraries/haskell/digestive-functors-snap {};
 
   dimensional = callPackage ../development/libraries/haskell/dimensional {};
