From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slop: 4.1.15 -> 4.1.16
Date: Tue, 22 Sep 2015 00:01:16 +0000
Message-ID: <9986.patch.5dcb0c944f58@nixpkgs.nixlore.dev>
In-Reply-To: <9986@nixpkgs.nixlore.dev>
References: <9986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9986/commits/5dcb0c944f58e628fcee667403eee21af633ee8e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/slop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/slop/default.nix b/pkgs/tools/misc/slop/default.nix
index 62ec5ab2d63e..800fad3b564e 100644
--- a/pkgs/tools/misc/slop/default.nix
+++ b/pkgs/tools/misc/slop/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "slop-${version}";
-  version = "4.1.15";
+  version = "4.1.16";
 
   src = fetchurl {
     url = "https://github.com/naelstrof/slop/archive/v${version}.tar.gz";
-    sha256 = "e20fd47de898abcb537c8100faed859eef4955d7784dbc52470570dae403f02e";
+    sha256 = "0679ax0jr97x91hmp9qrspdka8cvl3xa77z92k4qgicbnb6hr7y2";
   };
 
   buildInputs = [ cmake gengetopt libX11 libXext ]
