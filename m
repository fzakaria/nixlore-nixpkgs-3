From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] filezilla: support GTK3
Date: Sat, 09 Nov 2019 23:19:25 +0000
Message-ID: <73145.patch.48153060fadb@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/48153060fadbe31b0aa59537c5e824ebee24208d
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ftp/filezilla/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index f12fdefc781b..0c4bccd43505 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -4,7 +4,6 @@
 , dbus
 , gettext
 , gnutls
-, gtk2
 , libfilezilla
 , libidn
 , nettle
@@ -35,7 +34,6 @@ stdenv.mkDerivation rec {
     dbus
     gettext
     gnutls
-    gtk2
     libfilezilla
     libidn
     nettle
@@ -43,6 +41,7 @@ stdenv.mkDerivation rec {
     sqlite
     tinyxml
     wxGTK30
+    wxGTK30.gtk
     xdg_utils
   ];
 
