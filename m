From: "bb010g" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hub-unstable: remove
Date: Sat, 19 Oct 2019 02:53:33 +0000
Message-ID: <71378.patch.925404027a5d@nixpkgs.nixlore.dev>
In-Reply-To: <71378@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378/commits/925404027a5d81b89e624110de7d07cde9173bcb
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been here for 2 years; we can remove it.

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/applications/version-management/git-and-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
index 0f6dea75c6fb..33626a126492 100644
--- a/pkgs/applications/version-management/git-and-tools/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -167,8 +167,6 @@ let
     inherit (darwin) Security;
   };
 
-  hubUnstable = throw "use gitAndTools.hub instead";
-
   lab = callPackage ./lab { };
 
   lefthook = callPackage ./lefthook { };
