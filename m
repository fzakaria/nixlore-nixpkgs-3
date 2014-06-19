From: "Daniel Austin" <dan@fluffynukeit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Moved snapWebRoutes to correct location alphabetically.
Date: Thu, 19 Jun 2014 06:15:56 +0000
Message-ID: <3009.patch.3a7be73592db@nixpkgs.nixlore.dev>
In-Reply-To: <3009@nixpkgs.nixlore.dev>
References: <3009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3009/commits/3a7be73592db946453889bf9e99e682db6b7f28c
X-GitHub-Login: fluffynukeit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 96cf3cd92cf2..2138ad0c899a 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1990,8 +1990,6 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   snapBlaze = callPackage ../development/libraries/haskell/snap-blaze/default.nix {};
 
-  snapWebRoutes = callPackage ../development/libraries/haskell/snap-web-routes/default.nix {};
-
   snapCore = callPackage ../development/libraries/haskell/snap/core.nix {};
 
   snapCORS = callPackage ../development/libraries/haskell/snap-cors {};
@@ -2001,7 +1999,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   snapLoaderStatic = callPackage ../development/libraries/haskell/snap/loader-static.nix {};
 
   snapServer = callPackage ../development/libraries/haskell/snap/server.nix {};
-
+ 
+  snapWebRoutes = callPackage ../development/libraries/haskell/snap-web-routes/default.nix {};
+  
   snowball = callPackage ../development/libraries/haskell/snowball {};
 
   socks = callPackage ../development/libraries/haskell/socks {};
