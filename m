From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] emacs-prop-menu: 0.1.2 -> 0.1.2
Date: Sat, 24 Sep 2016 00:36:35 +0000
Message-ID: <18907.patch.d8be7ba8772f@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/d8be7ba8772fd4ea4899eca92a9913b4b7a490cd
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 02db15ac50c4..c153cda4c305 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,21 +311,6 @@ let
     inherit lib;
   };
 
-  prop-menu = melpaBuild rec {
-    pname   = "prop-menu";
-    version = "0.1.2";
-    src = fetchFromGitHub {
-      owner  = "david-christiansen";
-      repo   = "${pname}-el";
-      rev    = version;
-      sha256 = "18ap2liz5r5a8ja2zz9182fnfm47jnsbyblpq859zks356k37iwc";
-    };
-    meta = {
-      description = "Library for computing context menus based on text properties and overlays in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   pyvenv = melpaBuild rec {
     pname = "pyvenv";
     version = "1.7";
