From: "Kris Jenkins" <krisajenkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Correcting some non-camel-cased haskell-packages entries.
Date: Fri, 09 Jan 2015 13:07:28 +0000
Message-ID: <5662.patch.63951837e745@nixpkgs.nixlore.dev>
In-Reply-To: <5662@nixpkgs.nixlore.dev>
References: <5662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5662/commits/63951837e7451e4734278615ed7471250e727ceb
X-GitHub-Login: krisajenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 444778ab53a5..1a3519e85ae6 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -570,7 +570,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   csv = callPackage ../development/libraries/haskell/csv {};
 
-  csv-conduit = callPackage ../development/libraries/haskell/csv-conduit {};
+  csvConduit = callPackage ../development/libraries/haskell/csv-conduit {};
 
   cssText = callPackage ../development/libraries/haskell/css-text {};
 
@@ -2161,7 +2161,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   reserve = callPackage ../development/libraries/haskell/reserve {};
 
-  reverse-apply = callPackage ../development/libraries/haskell/reverse-apply {};
+  reverseApply = callPackage ../development/libraries/haskell/reverse-apply {};
 
   rvar = callPackage ../development/libraries/haskell/rvar {};
 
@@ -2316,7 +2316,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   shelly = callPackage ../development/libraries/haskell/shelly {};
 
-  shell-conduit = callPackage ../development/libraries/haskell/shell-conduit {};
+  shellConduit = callPackage ../development/libraries/haskell/shell-conduit {};
 
   simpleConduit = callPackage ../development/libraries/haskell/simple-conduit {};
 
@@ -3104,7 +3104,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   idris = callPackage ../development/compilers/idris/wrapper.nix {};
 
-  nc-indicators = callPackage ../applications/misc/nc-indicators {};
+  ncIndicators = callPackage ../applications/misc/nc-indicators {};
 
   sloane = callPackage ../applications/science/math/sloane {};
 
