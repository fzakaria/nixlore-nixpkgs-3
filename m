From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] emacs-browse-kill-ring: 20140104 -> 2.0.0
Date: Sat, 24 Sep 2016 00:35:39 +0000
Message-ID: <18907.patch.a3dc1c596741@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/a3dc1c596741aee2e8fbc014d871a6b780721cd2
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 1aa34ea6fed6..fcaacca4f2ad 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -151,21 +151,6 @@ let
     };
   };
 
-  browse-kill-ring = melpaBuild rec {
-    pname   = "browse-kill-ring";
-    version = "20140104";
-    src = fetchFromGitHub {
-      owner  = pname;
-      repo   = pname;
-      rev    = "f81ca5f14479fa9e938f89bf8f6baa3c4bdfb755";
-      sha256 = "149g4qs5dqy6yzdj5smb39id5f72bz64qfv5bjf3ssvhwl2rfba8";
-    };
-    meta = {
-      description = "Interactively insert items from Emacs kill-ring";
-      license = gpl2Plus;
-    };
-  };
-
   button-lock = melpaBuild rec {
     pname   = "button-lock";
     version = "1.0.2";
