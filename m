From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] emacs-parsebib: 20151006 -> 1.0.5
Date: Sat, 24 Sep 2016 00:36:29 +0000
Message-ID: <18907.patch.e678a5c3ade7@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/e678a5c3ade7f435d0c614ac0ee0a624ad314675
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 26f19f9f9b90..437cae25f2b6 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -311,21 +311,6 @@ let
     inherit lib;
   };
 
-  parsebib = melpaBuild rec {
-    pname = "parsebib";
-    version = "20151006";
-    src = fetchFromGitHub {
-      owner = "joostkremers";
-      repo = pname;
-      rev = "9a1f60bed2814dfb5cec2b92efb5951a4b465cce";
-      sha256 = "0n91whyjnrdhb9bqfif01ygmwv5biwpz2pvjv5w5y1d4g0k1x9ml";
-    };
-    meta = {
-      description = "Emacs library for reading .bib files";
-      license = bsd3;
-    };
-  };
-
   perspective = melpaBuild rec {
     pname   = "perspective";
     version = "1.12";
