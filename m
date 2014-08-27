From: "Alp Mestanogullari" <alpmestan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] use camelCase instead of dashes for servant package names in haskell-packages.nix
Date: Wed, 27 Aug 2014 16:19:08 +0000
Message-ID: <3819.patch.47519e732b2d@nixpkgs.nixlore.dev>
In-Reply-To: <3819@nixpkgs.nixlore.dev>
References: <3819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3819/commits/47519e732b2d304ea38d226fc45bee5fdb711ba3
X-GitHub-Login: alpmestan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6ecaf116db24..7a4d4c4f10bd 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2154,13 +2154,13 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   servant = callPackage ../development/libraries/haskell/servant {};
 
-  servant-pool = callPackage ../development/libraries/haskell/servant-pool {};
+  servantPool = callPackage ../development/libraries/haskell/servant-pool {};
 
-  servant-postgresql = callPackage ../development/libraries/haskell/servant-postgresql {};
+  servantPostgresql = callPackage ../development/libraries/haskell/servant-postgresql {};
 
-  servant-response = callPackage ../development/libraries/haskell/servant-response {};
+  servantResponse = callPackage ../development/libraries/haskell/servant-response {};
 
-  servant-scotty = callPackage ../development/libraries/haskell/servant-scotty {};
+  servantScotty = callPackage ../development/libraries/haskell/servant-scotty {};
 
   setenv = callPackage ../development/libraries/haskell/setenv {};
 
