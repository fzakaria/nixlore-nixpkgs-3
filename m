From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: update from 2.4.4 to 2.5
Date: Wed, 10 Dec 2014 09:08:22 +0000
Message-ID: <5279.patch.0faf733a2625@nixpkgs.nixlore.dev>
In-Reply-To: <5279@nixpkgs.nixlore.dev>
References: <5279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5279/commits/0faf733a2625560d7a0ee6dc986f328a2a77b045
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/2.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/2.x.nix b/pkgs/development/libraries/ffmpeg/2.x.nix
index bdd4b0392b9a..69b7ee4fed50 100644
--- a/pkgs/development/libraries/ffmpeg/2.x.nix
+++ b/pkgs/development/libraries/ffmpeg/2.x.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.4.4";
+  version = "2.5";
   name = "ffmpeg-${version}";
 
   src = fetchurl {
     url = "http://www.ffmpeg.org/releases/${name}.tar.bz2";
-    sha256 = "1z2a940fjryabwqzg5pw5k1r7ivkqdch4p2wbihb5f0z43043l4s";
+    sha256 = "1b2pipa8wzbsvb6rbwzypi3vlvdvc0zjz4zm2s8my9309dlzv30l";
   };
 
   subtitleSupport = config.ffmpeg.subtitle or true;
