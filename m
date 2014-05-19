From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/73] libpeas: add 1.10.0 version
Date: Mon, 19 May 2014 20:24:32 +0000
Message-ID: <2694.patch.bfae2a646b26@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694/commits/bfae2a646b26209eb19e69522d9a0681dea79b02
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/core/libpeas/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.12/core/libpeas/default.nix b/pkgs/desktops/gnome-3/3.12/core/libpeas/default.nix
index 9cf8426104be..547a52ccf9ab 100644
--- a/pkgs/desktops/gnome-3/3.12/core/libpeas/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/core/libpeas/default.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation rec {
   name = "libpeas-${version}";
-  version = "1.9.0";
+  version = "1.10.0";
 
   buildInputs =  [
    intltool pkgconfig
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libpeas/1.9/${name}.tar.xz";
-    sha256 = "13fzyzv6c0cfdj83z1s16lv8k997wpnzyzr0wfwcfkcmvz64g1q0";
+    url = "mirror://gnome/sources/libpeas/1.10/${name}.tar.xz";
+    sha256 = "4695bc40e4885a903dbc5ce6a3704392feae63af51fd4da7a3888bb88ca78c47";
   };
 
   preFixup = ''
