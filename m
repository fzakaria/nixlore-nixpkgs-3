From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] enlightenment.efl: migrate to python3
Date: Sat, 02 May 2020 03:32:47 +0000
Message-ID: <86519.patch.58d1eb1a6c1e@nixpkgs.nixlore.dev>
In-Reply-To: <86519@nixpkgs.nixlore.dev>
References: <86519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86519/commits/58d1eb1a6c1eca5ea05929218b1c44ce4ec7a075
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/efl.nix b/pkgs/desktops/enlightenment/efl.nix
index 4b151c3f559c..bd6c0529925a 100644
--- a/pkgs/desktops/enlightenment/efl.nix
+++ b/pkgs/desktops/enlightenment/efl.nix
@@ -44,7 +44,7 @@
 , openjpeg
 , openssl
 , poppler
-, python27Packages
+, python3Packages
 , systemd
 , udev
 , utillinux
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
     luajit
     openjpeg
     poppler
-    python27Packages.dbus-python
+    python3Packages.dbus-python
     utillinux
     xorg.libXScrnSaver
     xorg.libXcomposite
