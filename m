From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_almanah:_0.12.4_=E2=86=92_0.13.0?=
Date: Wed, 23 Dec 2026 05:47:11 +0000
Message-ID: <606285.patch.50198ccc4f52@nixpkgs.nixlore.dev>
In-Reply-To: <606285@nixpkgs.nixlore.dev>
References: <606285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606285/commits/50198ccc4f52622e817b8392de7388048009c7f0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/almanah/-/blob/0.13.0/NEWS.md
https://gitlab.gnome.org/GNOME/almanah/-/compare/0.12.4...0.13.0
---
 pkgs/by-name/al/almanah/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
index eaed84931a75..eb9ff97d02d5 100644
--- a/pkgs/by-name/al/almanah/package.nix
+++ b/pkgs/by-name/al/almanah/package.nix
@@ -14,7 +14,6 @@
   gtk3,
   gtksourceview4,
   gtkspell3,
-  libcryptui,
   libxml2,
   meson,
   ninja,
@@ -25,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "almanah";
-  version = "0.12.4";
+  version = "0.13.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/almanah/${lib.versions.majorMinor finalAttrs.version}/almanah-${finalAttrs.version}.tar.xz";
-    sha256 = "DywW6Gkohf0lrX3Mw/UawrS4h2JOaOfqH2SulHkxlFI=";
+    sha256 = "59pf+lkKoL0Mel0wSMdcWC9us71iGmvYyBQ5VXNTrPs=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     gtksourceview4
     gtkspell3
-    libcryptui
     sqlite
   ];
 
