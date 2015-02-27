From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminology: update to 0.8.0
Date: Fri, 27 Feb 2015 14:24:46 +0000
Message-ID: <6589.patch.aff40662936d@nixpkgs.nixlore.dev>
In-Reply-To: <6589@nixpkgs.nixlore.dev>
References: <6589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6589/commits/aff40662936d4c17c9e2b139858e437a5f4ecf5a
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/e19/terminology.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/e19/terminology.nix b/pkgs/desktops/e19/terminology.nix
index 7b3bcbc5e401..1fe39c13321e 100644
--- a/pkgs/desktops/e19/terminology.nix
+++ b/pkgs/desktops/e19/terminology.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, pkgconfig, e19 }:
 stdenv.mkDerivation rec {
   name = "terminology-${version}";
-  version = "0.7.0";
+  version = "0.8.0";
   src = fetchurl {
     url = "http://download.enlightenment.org/rel/apps/terminology/${name}.tar.gz";
-    sha256 = "1x248dh9r292r8ycvf43vrfk4l8wpli50sgywp0zy3q93f8ljgs5";
+    sha256 = "7a10d44b023cf6134c2483304e4ad33bea6df0f11266aec482f54fa67a3ce628";
   };
   buildInputs = [ pkgconfig e19.efl e19.elementary ];
   preConfigure = ''
