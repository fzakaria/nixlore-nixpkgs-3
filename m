From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixed missing gtk icons in gImageReader application
Date: Fri, 08 Feb 2019 15:22:51 +0000
Message-ID: <55451.patch.607810a35c76@nixpkgs.nixlore.dev>
In-Reply-To: <55451@nixpkgs.nixlore.dev>
References: <55451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55451/commits/607810a35c76d4142374266a32aa5d05841a963d
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gImageReader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
index 75783805fa3b..2c710c79f060 100644
--- a/pkgs/applications/misc/gImageReader/default.nix
+++ b/pkgs/applications/misc/gImageReader/default.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
     gnome3.gtksourceviewmm
     cairomm
     json-glib
+    gnome3.defaultIconTheme
   ];
 
   # interface type can be where <type> is either gtk, qt5, qt4
