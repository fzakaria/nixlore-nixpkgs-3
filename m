From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix marathon package
Date: Fri, 20 Feb 2015 16:31:19 +0000
Message-ID: <6475.patch.b0277e5b0dbf@nixpkgs.nixlore.dev>
In-Reply-To: <6475@nixpkgs.nixlore.dev>
References: <6475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6475/commits/b0277e5b0dbf6faa7bba85196dde0dc060761249
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d4973563d7c..211601bd2403 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10027,8 +10027,6 @@ let
 
     magit = callPackage ../applications/editors/emacs-modes/magit { };
 
-    marathon = callPackage ../applications/networking/cluster/marathon { };
-
     maudeMode = callPackage ../applications/editors/emacs-modes/maude { };
 
     metaweblog = callPackage ../applications/editors/emacs-modes/metaweblog { };
@@ -10744,6 +10742,8 @@ let
 
   makeself = callPackage ../applications/misc/makeself { };
 
+  marathon = callPackage ../applications/networking/cluster/marathon { };
+
   matchbox = callPackage ../applications/window-managers/matchbox { };
 
   mcpp = callPackage ../development/compilers/mcpp { };
