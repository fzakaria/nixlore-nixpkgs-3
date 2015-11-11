From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clfswm: add maintainer
Date: Wed, 11 Nov 2015 05:58:30 +0000
Message-ID: <10956.patch.a911a4f4c5a6@nixpkgs.nixlore.dev>
In-Reply-To: <10956@nixpkgs.nixlore.dev>
References: <10956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10956/commits/a911a4f4c5a67ad72d0083e6492a1b937038f42e
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                  | 1 +
 pkgs/applications/window-managers/clfswm/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index bf054ef7fd59..e3c0056d08b2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -246,6 +246,7 @@
   rob = "Rob Vermaas <rob.vermaas@gmail.com>";
   robberer = "Longrin Wischnewski <robberer@freakmail.de>";
   robbinch = "Robbin C. <robbinch33@gmail.com>";
+  robgssp = "Rob Glossop <robgssp@gmail.com>";
   roconnor = "Russell O'Connor <roconnor@theorem.ca>";
   roelof = "Roelof Wobben <rwobben@hotmail.com>";
   romildo = "José Romildo Malaquias <malaquias@gmail.com>";
diff --git a/pkgs/applications/window-managers/clfswm/default.nix b/pkgs/applications/window-managers/clfswm/default.nix
index 6eb55348e600..ec9009493920 100644
--- a/pkgs/applications/window-managers/clfswm/default.nix
+++ b/pkgs/applications/window-managers/clfswm/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     description = "A(nother) Common Lisp FullScreen Window Manager";
     homepage    = https://common-lisp.net/project/clfswm/;
     license     = licenses.gpl3;
+    maintainers = with maintainers; [ robgssp ];
     platforms   = platforms.linux;
   };
 }
