From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "lib/maintainers: add new maintainers before maintainers merge"
Date: Sun, 04 Mar 2018 03:34:40 +0000
Message-ID: <36278.patch.43217601b0b9@nixpkgs.nixlore.dev>
In-Reply-To: <36278@nixpkgs.nixlore.dev>
References: <36278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36278/commits/43217601b0b90b45ebf3c37f3f6241aee80e9ca0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit aecebe828082c60053887e823c13a416eb138cd3.
---
 lib/maintainers.nix | 40 ----------------------------------------
 1 file changed, 40 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index f397ee0ddb8c..5f47b01ec131 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -459,11 +459,6 @@
     github = "aycanirican";
     name = "Aycan iRiCAN";
   };
-  babariviere = {
-    email = "babariviere@protonmail.com";
-    github = "babariviere";
-    name = "babariviere";
-  };
   bachp = {
     email = "pascal.bach@nextrem.ch";
     github = "bachp";
@@ -1059,11 +1054,6 @@
     github = "earldouglas";
     name = "James Earl Douglas";
   };
-  earvstedt = {
-    email = "erik.arvstedt@gmail.com";
-    github = "erikarvstedt";
-    name = "Erik Arvstedt";
-  };
   ebzzry = {
     email = "ebzzry@ebzzry.io";
     github = "ebzzry";
@@ -1167,11 +1157,6 @@
     github = "ericbmerritt";
     name = "Eric Merritt";
   };
-  erosennin = {
-    email = "ag@sologoc.com";
-    github = "erosennin";
-    name = "Andrey Golovizin";
-  };
   ericsagnes = {
     email = "eric.sagnes@gmail.com";
     github = "ericsagnes";
@@ -1913,11 +1898,6 @@
     github = "layus";
     name = "Guillaume Maudoux";
   };
-  lblasc = {
-    email = "lblasc@znode.net";
-    github = "lblasc";
-    name = "Luka Blaskovic";
-  };
   ldesgoui = {
     email = "ldesgoui@gmail.com";
     github = "ldesgoui";
@@ -1953,11 +1933,6 @@
     github = "leonardoce";
     name = "Leonardo Cecchi";
   };
-  lejonet = {
-    email = "daniel@kuehn.se";
-    github = "lejonet";
-    name = "Daniel Kuehn";
-  };
   lethalman = {
     email = "lucabru@src.gnome.org";
     github = "lethalman";
@@ -3428,11 +3403,6 @@
     github = "telotortium";
     name = "Robert Irelan";
   };
-  teozkr = {
-    email = "teo@nullable.se";
-    github = "teozkr";
-    name = "Teo Klestrup Röijezon";
-  };
   teto = {
     email = "mcoudron@hotmail.com";
     github = "teto";
@@ -3493,11 +3463,6 @@
     github = "timokau";
     name = "Timo Kaufmann";
   };
-  timor = {
-    email = "timor.dd@googlemail.com";
-    github = "timor";
-    name = "timor";
-  };
   tiramiseb = {
     email = "sebastien@maccagnoni.eu";
     github = "tiramiseb";
@@ -3813,11 +3778,6 @@
     github = "xeji";
     name = "xeji";
   };
-  xnaveira = {
-    email = "xnaveira@gmail.com";
-    github = "xnaveira";
-    name = "Xavier Naveira";
-  };
   xnwdd = {
     email = "nwdd+nixos@no.team";
     github = "xnwdd";
