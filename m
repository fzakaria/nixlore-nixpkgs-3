From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mediainfo: Add myself to meta.maintainers.
Date: Wed, 17 Dec 2014 00:54:47 +0000
Message-ID: <5363.patch.858b5e54c7be@nixpkgs.nixlore.dev>
In-Reply-To: <5363@nixpkgs.nixlore.dev>
References: <5363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5363/commits/858b5e54c7be9bfefd72b34297f8022869a6b8bc
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                 | 1 +
 pkgs/applications/misc/mediainfo/default.nix        | 1 +
 pkgs/development/libraries/libmediainfo/default.nix | 1 +
 pkgs/development/libraries/libzen/default.nix       | 1 +
 4 files changed, 4 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index c948de91cd74..b4f82822d13a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -50,6 +50,7 @@
   davidrusu = "David Rusu <davidrusu.me@gmail.com>";
   dbohdan = "Danyil Bohdan <danyil.bohdan@gmail.com>";
   DerGuteMoritz = "Moritz Heidkamp <moritz@twoticketsplease.de>";
+  devhell = "devhell <\"^\"@regexmail.net>";
   dmalikov = "Dmitry Malikov <malikov.d.y@gmail.com>";
   doublec = "Chris Double <chris.double@double.co.nz>";
   ederoyd46 = "Matthew Brown <matt@ederoyd.co.uk>";
diff --git a/pkgs/applications/misc/mediainfo/default.nix b/pkgs/applications/misc/mediainfo/default.nix
index 6b6769746591..cad5aa1951ee 100644
--- a/pkgs/applications/misc/mediainfo/default.nix
+++ b/pkgs/applications/misc/mediainfo/default.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation {
     homepage = http://mediaarena.net/;
     license = stdenv.lib.licenses.bsd2;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.devhell ];
   };
 }
diff --git a/pkgs/development/libraries/libmediainfo/default.nix b/pkgs/development/libraries/libmediainfo/default.nix
index 070f7c9e60c0..0dd42bb093ec 100644
--- a/pkgs/development/libraries/libmediainfo/default.nix
+++ b/pkgs/development/libraries/libmediainfo/default.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation {
     homepage = http://mediaarena.net/;
     license = stdenv.lib.licenses.bsd2;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.devhell ];
   };
 }
diff --git a/pkgs/development/libraries/libzen/default.nix b/pkgs/development/libraries/libzen/default.nix
index 9d3633eb7559..79649a024570 100644
--- a/pkgs/development/libraries/libzen/default.nix
+++ b/pkgs/development/libraries/libzen/default.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation {
     homepage = http://mediaarena.net/;
     license = stdenv.lib.licenses.bsd2;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.devhell ];
   };
 }
