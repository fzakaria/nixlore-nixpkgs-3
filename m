From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: 19-20140130 -> 19-20161030
Date: Sun, 20 Nov 2016 23:17:22 +0000
Message-ID: <20592.patch.6dae6b874016@nixpkgs.nixlore.dev>
In-Reply-To: <20592@nixpkgs.nixlore.dev>
References: <20592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20592/commits/6dae6b87401637fd6ab9c242a95848bba1c773b2
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index 5d8c2430ab9f..98a5513c7e7a 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, alsaLib, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  name = "portaudio-19-20140130";
-  
+  name = "portaudio-19-20161030";
+
   src = fetchurl {
-    url = http://www.portaudio.com/archives/pa_stable_v19_20140130.tgz;
+    url = http://www.portaudio.com/archives/pa_stable_v190600_20161030.tgz;
     sha256 = "0mwddk4qzybaf85wqfhxqlf0c5im9il8z03rd4n127k8y2jj9q4g";
   };
 
