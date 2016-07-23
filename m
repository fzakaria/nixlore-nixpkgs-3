From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponymix: 4 -> 5
Date: Sat, 23 Jul 2016 13:10:32 +0000
Message-ID: <17204.patch.e0db9c884559@nixpkgs.nixlore.dev>
In-Reply-To: <17204@nixpkgs.nixlore.dev>
References: <17204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17204/commits/e0db9c884559f5372c8e3450336eb18e68ce55a1
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ponymix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/ponymix/default.nix b/pkgs/applications/audio/ponymix/default.nix
index 0b5947e16f40..cbc516fb288d 100644
--- a/pkgs/applications/audio/ponymix/default.nix
+++ b/pkgs/applications/audio/ponymix/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   name = "ponymix-${version}";
-  version = "4";
+  version = "5";
   src = fetchurl {
     url = "http://code.falconindy.com/archive/ponymix/${name}.tar.xz";
-    sha256 = "008pk3sqc8955k2f502z1syzv43a4q0yk5ws69lgpqfsy1mzki2d";
+    sha256 = "0qn2kms9h9b7da2xzkdgzrykhhdywr4psxnz03j8rg7wa9nwfw0x";
   };
 
   buildInputs = [ libpulseaudio libnotify ];
