From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] emacs-moe-theme: 1.0 -> 20160907.727
Date: Sat, 24 Sep 2016 00:36:24 +0000
Message-ID: <18907.patch.04038fc54799@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/04038fc5479919b7abb704599cfbdae0cfccba73
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index cbe3a0394930..1ca94cf89429 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -307,21 +307,6 @@ let
     };
   };
 
-  moe-theme = melpaBuild rec {
-    pname   = "moe-theme";
-    version = "1.0";
-    src = fetchFromGitHub {
-      owner  = "kuanyui";
-      repo   = "${pname}.el";
-      rev    = "39384a7a9e6886f3a3d79efac4009fcd800a4a14";
-      sha256 = "0i7m15x9sij5wh0gwbijsis8a4jm8izywj7xprk21644ndskvfiz";
-    };
-    meta = {
-      description = "A set of Emacs themes optimized for terminals with 256 colors";
-      license = gpl3Plus;
-    };
-  };
-
   monokai-theme = melpaBuild rec {
     pname   = "monokai-theme";
     version = "1.0.0";
