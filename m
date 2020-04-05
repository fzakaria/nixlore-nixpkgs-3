From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/50] qradiolink: format inputs
Date: Sun, 05 Apr 2020 21:49:31 +0000
Message-ID: <84401.patch.06e6df55f13b@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/06e6df55f13bb135aec90a8455bbaa05fc8f0058
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/radio/qradiolink/default.nix | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
index 1c31023273de..090be035a3b2 100644
--- a/pkgs/applications/radio/qradiolink/default.nix
+++ b/pkgs/applications/radio/qradiolink/default.nix
@@ -1,7 +1,19 @@
-{ stdenv, fetchFromGitHub, alsaLib, boost
-, qt4, libpulseaudio, codec2, libconfig
-, gnuradio, gr-osmosdr, gsm
-, libopus, libjpeg, protobuf, qwt, speex
+{ stdenv
+, fetchFromGitHub
+, alsaLib
+, boost
+, qt4
+, libpulseaudio
+, codec2
+, libconfig
+, gnuradio
+, gr-osmosdr
+, gsm
+, libopus
+, libjpeg
+, protobuf
+, qwt
+, speex
 } :
 
 stdenv.mkDerivation rec {
