From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove empty line.
Date: Sat, 16 Aug 2014 07:23:00 +0000
Message-ID: <3625.patch.9115ce22d47e@nixpkgs.nixlore.dev>
In-Reply-To: <3625@nixpkgs.nixlore.dev>
References: <3625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3625/commits/9115ce22d47efaa67621257cd6e3ce8494707973
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/hdaemonize/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/hdaemonize/default.nix b/pkgs/development/libraries/haskell/hdaemonize/default.nix
index ba5d00e3845b..e342773775d0 100644
--- a/pkgs/development/libraries/haskell/hdaemonize/default.nix
+++ b/pkgs/development/libraries/haskell/hdaemonize/default.nix
@@ -14,4 +14,3 @@ cabal.mkDerivation (self: {
     platforms = self.ghc.meta.platforms;
   };
 })
-
