From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libva-intel-driver: 1.3.2 -> 1.4.1
Date: Mon, 29 Dec 2014 11:21:18 +0000
Message-ID: <5502.patch.c1ab53913542@nixpkgs.nixlore.dev>
In-Reply-To: <5502@nixpkgs.nixlore.dev>
References: <5502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5502/commits/c1ab539135429db30be93bc167db5dc56492dc08
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vaapi-intel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vaapi-intel/default.nix b/pkgs/development/libraries/vaapi-intel/default.nix
index 2c553aeded32..5817d38d5e49 100644
--- a/pkgs/development/libraries/vaapi-intel/default.nix
+++ b/pkgs/development/libraries/vaapi-intel/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, pkgconfig, libdrm, libva, libX11, intel-gpu-tools, mesa_noglu, wayland, python, gnum4 }:
 
 stdenv.mkDerivation rec {
-  name = "libva-intel-driver-1.3.2";
+  name = "libva-intel-driver-1.4.1";
 
   src = fetchurl {
     url = "http://www.freedesktop.org/software/vaapi/releases/libva-intel-driver/${name}.tar.bz2";
-    sha256 = "1l8897plk74zcik6snk7hb5s4ga0d2vypccfkh0bp1fb2775dn8i";
+    sha256 = "1v0zqb2phl1q8c9awz8j10zv91ik0bk44hbx7r7214k0pb3q8rzy";
   };
 
   prePatch = ''
