From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] Typo
Date: Fri, 11 Sep 2015 00:36:21 +0000
Message-ID: <9784.patch.9175b7b51219@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/9175b7b51219084840ff735f17a49591f11cf10a
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58dd20778532..bfbe9976c116 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2770,8 +2770,6 @@ let
   pycangjie = callPackage ../development/python-modules/pycangjie { };
 
   pydb = callPackage ../development/tools/pydb { };
-  
-  pyenv = callPackage ../development/python/pyenv { };
 
   pyenv = callPackage ../development/python/pyenv { };
 
