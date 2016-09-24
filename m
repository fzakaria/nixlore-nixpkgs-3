From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] emacs-zenburn-theme: 2.2 -> 2.4
Date: Sat, 24 Sep 2016 00:36:56 +0000
Message-ID: <18907.patch.70aa094d556b@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/70aa094d556b13e0391501074ac90ab83f667b1d
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index c7a4359e8d1d..1e878e8b18cb 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -358,21 +358,6 @@ let
     };
   };
 
-  zenburn-theme = melpaBuild rec {
-    pname   = "zenburn-theme";
-    version = "2.2";
-    src = fetchFromGitHub {
-      owner  = "bbatsov";
-      repo   = "zenburn-emacs";
-      rev    = "v${version}";
-      sha256 = "1zspqpwgyv3969irg8p7zj3g4hww4bmnlvx33bvjyvvv5c4mg5wv";
-    };
-    meta = {
-      description = "An Emacs port of Vim's low contrast Zerburn theme";
-      license = gpl3Plus;
-    };
-  };
-
   };
 
 in
