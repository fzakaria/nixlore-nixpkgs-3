From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] Remove duplicate attribute
Date: Sun, 17 Feb 2013 22:56:56 +0000
Message-ID: <321.patch.1ab6957c69cf@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/1ab6957c69cf114d5180899039a3239526cb2bb8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eee8d221dc60..b821e3a6ee5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2959,8 +2959,6 @@ let
 
   bison26 = callPackage ../development/tools/parsing/bison/bison-2.6.nix { };
 
-  bison26 = callPackage ../development/tools/parsing/bison/bison-2.6.nix { };
-
   buildbot = callPackage ../development/tools/build-managers/buildbot {
     inherit (pythonPackages) twisted;
   };
