From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] emacs-monokai-theme: 1.0.0 -> 2.2.1
Date: Sat, 24 Sep 2016 00:36:25 +0000
Message-ID: <18907.patch.8c3f6486a680@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/8c3f6486a680b30297ea50354cc84d34d30a4251
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 1ca94cf89429..cd50aa647777 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -307,21 +307,6 @@ let
     };
   };
 
-  monokai-theme = melpaBuild rec {
-    pname   = "monokai-theme";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "oneKelvinSmith";
-      repo   = "monokai-emacs";
-      rev    = "v${version}";
-      sha256 = "02w7k4s4698p4adjy4a36na28sb1s2zw4xsjs7p2hv9iiw9kmyvz";
-    };
-    meta = {
-      description = "An Emacs port of TextMate' Monokai theme inspired by Zenburn theme";
-      license = gpl3Plus;
-    };
-  };
-
   multiple-cursors = melpaBuild rec {
     pname = "multiple-cursors";
     version = "20150627";
