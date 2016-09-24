From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] emacs-wgrep: 20141017 -> 2.1.10
Date: Sat, 24 Sep 2016 00:36:55 +0000
Message-ID: <18907.patch.2ee88e61bb3f@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/2ee88e61bb3f08e9c1e3585617ba12e74a2e127c
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 2acb93540387..c7a4359e8d1d 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -358,21 +358,6 @@ let
     };
   };
 
-  wgrep = melpaBuild rec {
-    pname   = "wgrep";
-    version = "20141017";
-    src = fetchFromGitHub {
-      owner  = "mhayashi1120";
-      repo   = "Emacs-wgrep";
-      rev    = "7ef26c51feaef8a5ec0929737130ab8ba326983c";
-      sha256 = "075z0glain0dp56d0cp468y5y88wn82ab26aapsrdzq8hmlshwn4";
-    };
-    meta = {
-      description = "Writable grep buffer mode for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
   zenburn-theme = melpaBuild rec {
     pname   = "zenburn-theme";
     version = "2.2";
