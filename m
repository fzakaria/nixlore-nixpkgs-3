From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] evil-indent-textobject: 0.2 -> 20130831.1519
Date: Sat, 24 Sep 2016 00:35:51 +0000
Message-ID: <18907.patch.3fadcaee0d65@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/3fadcaee0d65b97514ad3e25cd44ccf0af1e8ce1
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 31f848da33cd..0f2b00911fc7 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -213,22 +213,6 @@ let
     };
   };
 
-  evil-indent-textobject = melpaBuild rec {
-    pname   = "evil-indent-textobject";
-    version = "0.2";
-    src = fetchFromGitHub {
-      owner  = "cofi";
-      repo   = pname;
-      rev    = "70a1154a531b7cfdbb9a31d6922482791e20a3a7";
-      sha256 = "0nghisnc49ivh56mddfdlcbqv3y2vqzjvkpgwv3zp80ga6ghvdmz";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "Textobject for evil based on indentation";
-      license = gpl2Plus;
-    };
-  };
-
   evil-jumper = melpaBuild rec {
     pname   = "evil-jumper";
     version = "20151017";
