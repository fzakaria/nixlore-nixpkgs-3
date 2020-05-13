From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] enlightenment.efl: no python script depends on dbus-python
Date: Wed, 13 May 2020 18:55:22 +0000
Message-ID: <87757.patch.e3af180aa5e3@nixpkgs.nixlore.dev>
In-Reply-To: <87757@nixpkgs.nixlore.dev>
References: <87757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87757/commits/e3af180aa5e3a9c02ced11336661083aaba81f39
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/efl.nix b/pkgs/desktops/enlightenment/efl.nix
index ab3c4bdd7688..60e4d93c9431 100644
--- a/pkgs/desktops/enlightenment/efl.nix
+++ b/pkgs/desktops/enlightenment/efl.nix
@@ -121,7 +121,6 @@ stdenv.mkDerivation rec {
     luajit
     openjpeg
     poppler
-    python3Packages.dbus-python
     utillinux
     xorg.libXScrnSaver
     xorg.libXcomposite
