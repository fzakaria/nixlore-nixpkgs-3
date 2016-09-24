From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] emacs-log4e: 0.3.0 -> 0.3.0
Date: Sat, 24 Sep 2016 00:36:21 +0000
Message-ID: <18907.patch.95677873fda9@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/95677873fda9a15b448f21bbca95111fd3a08988
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index eb580e9fa78e..bcb3239dbcf9 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -295,21 +295,6 @@ let
     };
   };
 
-  log4e = melpaBuild rec {
-    pname = "log4e";
-    version = "0.3.0";
-    src = fetchFromGitHub {
-      owner = "aki2o";
-      repo  = pname;
-      rev   = "v${version}";
-      sha256 = "1l28n7a0v2zkknc70i1wn6qb5i21dkhfizzk8wcj28v44cgzk022";
-    };
-    meta = {
-      description = "Logging for elisp";
-      license = gpl2Plus;
-    };
-  };
-
   lui = melpaBuild rec {
     pname   = "lui";
     version = circe.version;
