From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/maintainers: add new maintainers before maintainers merge
Date: Wed, 28 Feb 2018 14:24:48 +0000
Message-ID: <36119.patch.050abd0aa469@nixpkgs.nixlore.dev>
In-Reply-To: <36119@nixpkgs.nixlore.dev>
References: <36119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36119/commits/050abd0aa46994ced89d6f3cfee198f8b38271e2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new maintainers that were added before merging the new `maintainers.nix`
file format.
---
 lib/maintainers.nix | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 5f47b01ec131..f397ee0ddb8c 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -459,6 +459,11 @@
     github = "aycanirican";
     name = "Aycan iRiCAN";
   };
+  babariviere = {
+    email = "babariviere@protonmail.com";
+    github = "babariviere";
+    name = "babariviere";
+  };
   bachp = {
     email = "pascal.bach@nextrem.ch";
     github = "bachp";
@@ -1054,6 +1059,11 @@
     github = "earldouglas";
     name = "James Earl Douglas";
   };
+  earvstedt = {
+    email = "erik.arvstedt@gmail.com";
+    github = "erikarvstedt";
+    name = "Erik Arvstedt";
+  };
   ebzzry = {
     email = "ebzzry@ebzzry.io";
     github = "ebzzry";
@@ -1157,6 +1167,11 @@
     github = "ericbmerritt";
     name = "Eric Merritt";
   };
+  erosennin = {
+    email = "ag@sologoc.com";
+    github = "erosennin";
+    name = "Andrey Golovizin";
+  };
   ericsagnes = {
     email = "eric.sagnes@gmail.com";
     github = "ericsagnes";
@@ -1898,6 +1913,11 @@
     github = "layus";
     name = "Guillaume Maudoux";
   };
+  lblasc = {
+    email = "lblasc@znode.net";
+    github = "lblasc";
+    name = "Luka Blaskovic";
+  };
   ldesgoui = {
     email = "ldesgoui@gmail.com";
     github = "ldesgoui";
@@ -1933,6 +1953,11 @@
     github = "leonardoce";
     name = "Leonardo Cecchi";
   };
+  lejonet = {
+    email = "daniel@kuehn.se";
+    github = "lejonet";
+    name = "Daniel Kuehn";
+  };
   lethalman = {
     email = "lucabru@src.gnome.org";
     github = "lethalman";
@@ -3403,6 +3428,11 @@
     github = "telotortium";
     name = "Robert Irelan";
   };
+  teozkr = {
+    email = "teo@nullable.se";
+    github = "teozkr";
+    name = "Teo Klestrup Röijezon";
+  };
   teto = {
     email = "mcoudron@hotmail.com";
     github = "teto";
@@ -3463,6 +3493,11 @@
     github = "timokau";
     name = "Timo Kaufmann";
   };
+  timor = {
+    email = "timor.dd@googlemail.com";
+    github = "timor";
+    name = "timor";
+  };
   tiramiseb = {
     email = "sebastien@maccagnoni.eu";
     github = "tiramiseb";
@@ -3778,6 +3813,11 @@
     github = "xeji";
     name = "xeji";
   };
+  xnaveira = {
+    email = "xnaveira@gmail.com";
+    github = "xnaveira";
+    name = "Xavier Naveira";
+  };
   xnwdd = {
     email = "nwdd+nixos@no.team";
     github = "xnwdd";
