From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] balsa: format with nixpkgs-fmt
Date: Thu, 14 May 2020 00:48:58 +0000
Message-ID: <87777.patch.717656fd03ef@nixpkgs.nixlore.dev>
In-Reply-To: <87777@nixpkgs.nixlore.dev>
References: <87777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87777/commits/717656fd03ef561a9d6384c3702a16e4707547c1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/balsa/default.nix  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/balsa/default.nix b/pkgs/applications/networking/mailreaders/balsa/default.nix
index 04d00a166aa8..5202606b9932 100644
--- a/pkgs/applications/networking/mailreaders/balsa/default.nix
+++ b/pkgs/applications/networking/mailreaders/balsa/default.nix
@@ -1,7 +1,22 @@
-{ stdenv, fetchurl, pkgconfig, intltool, glib, gtk3, gmime, gnutls,
-  webkitgtk, libesmtp, openssl, libnotify, gtkspell3, gpgme,
-  libcanberra-gtk3, libsecret, gtksourceview, gobject-introspection,
-  wrapGAppsHook
+{ stdenv
+, fetchurl
+, pkgconfig
+, intltool
+, glib
+, gtk3
+, gmime
+, gnutls
+, webkitgtk
+, libesmtp
+, openssl
+, libnotify
+, gtkspell3
+, gpgme
+, libcanberra-gtk3
+, libsecret
+, gtksourceview
+, gobject-introspection
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
