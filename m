From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] epiphany: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:53 +0000
Message-ID: <601400.patch.e6fb3a3a08de@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e6fb3a3a08deb5da24032fca0a3dca40dbdf012b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151953.EOaSgirjAoYvBlF7XT6hcG1LF68o-kPGud_7_kHsupU@z>

---
 pkgs/by-name/ep/epiphany/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 4961bce40968..963dc9ed0d23 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -27,7 +27,7 @@
   isocodes,
   desktop-file-utils,
   docutils,
-  nettle,
+  nettle_4,
   gdk-pixbuf,
   gst_all_1,
   json-glib,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libsoup_3
     libxml2
-    nettle
+    nettle_4
     p11-kit
     sqlite
     webkitgtk_6_0
