From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pluma: also add default icon theme
Date: Sun, 06 Aug 2017 15:44:09 +0000
Message-ID: <27984.patch.025222ec799a@nixpkgs.nixlore.dev>
In-Reply-To: <27984@nixpkgs.nixlore.dev>
References: <27984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27984/commits/025222ec799a460bb4aa29d82ab63703e6a960a1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/pluma/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/mate/pluma/default.nix b/pkgs/desktops/mate/pluma/default.nix
index 29df4fc475a7..a290c404469c 100644
--- a/pkgs/desktops/mate/pluma/default.nix
+++ b/pkgs/desktops/mate/pluma/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
     python
     gnome3.gtksourceview
     gnome3.libpeas
+    gnome3.defaultIconTheme
     mate.mate-desktop
   ];
 
