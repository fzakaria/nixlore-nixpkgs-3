From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pal: 0.4.2 -> 0.4.3
Date: Sun, 20 Sep 2015 13:42:21 +0000
Message-ID: <9959.patch.34b3860909e5@nixpkgs.nixlore.dev>
In-Reply-To: <9959@nixpkgs.nixlore.dev>
References: <9959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9959/commits/34b3860909e57b104bd95d99195a1ddc7db6f54f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pal/default.nix b/pkgs/tools/misc/pal/default.nix
index 2a081b882ab8..ff7279d0d57c 100644
--- a/pkgs/tools/misc/pal/default.nix
+++ b/pkgs/tools/misc/pal/default.nix
@@ -1,10 +1,10 @@
 {stdenv, fetchurl, ncurses, glib, gettext, readline, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  name = "pal-0.4.2";
+  name = "pal-0.4.3";
   src = fetchurl {
     url = "mirror://sourceforge/palcal/${name}.tgz";
-    sha256 = "1601nsspxscm7bp9g9bkia0ij0mx2lpskl2fqhs5r0smp92121nx";
+    sha256 = "072mahxvd7lcvrayl32y589w4v3vh7bmlcnhiksjylknpsvhqiyf";
   };
 
   patchPhase = ''
