From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xvfb: drop unused dependencies
Date: Thu, 24 Dec 2026 18:40:29 +0000
Message-ID: <606994.patch.879161281f05@nixpkgs.nixlore.dev>
In-Reply-To: <606994@nixpkgs.nixlore.dev>
References: <606994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606994/commits/879161281f0512e4ec58809ed913f216b0038981
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvfb/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index a9dd5c86925a..6d34a13356a0 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -13,7 +13,6 @@
   libx11,
   libxau,
   libxcb,
-  libxcvt,
   libxdmcp,
   libxfixes,
   libxfont_2,
@@ -23,11 +22,6 @@
   mesa,
   openssl,
   pixman,
-  libxcb-util,
-  libxcb-image,
-  libxcb-keysyms,
-  libxcb-render-util,
-  libxcb-wm,
   xkbcomp,
   xkeyboard-config,
   xorgproto,
@@ -53,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxau
     libxcb
-    libxcvt
     libxdmcp
     libxfixes
     libxfont_2
@@ -62,11 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     mesa-gl-headers
     openssl
     pixman
-    libxcb-util
-    libxcb-image
-    libxcb-keysyms
-    libxcb-render-util
-    libxcb-wm
     xorgproto
     xtrans
   ]
