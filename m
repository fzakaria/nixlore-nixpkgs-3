From: "Marcin Janczyk" <m@dragonvr.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: 1.0.43.125 -> 1.0.45.182
Date: Sun, 18 Dec 2016 12:26:09 +0000
Message-ID: <21260.patch.9e49839e1866@nixpkgs.nixlore.dev>
In-Reply-To: <21260@nixpkgs.nixlore.dev>
References: <21260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21260/commits/9e49839e1866dcf4c45a7f5e38afa03f89e43d30
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 0ff4e2c1cbc3..a1a4d26e2a03 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -6,7 +6,7 @@ assert stdenv.system == "x86_64-linux";
 
 let
   # Please update the stable branch!
-  version = "1.0.43.125.g376063c5-91";
+  version = "1.0.45.182.gbbd5909f-72";
 
   deps = [
     alsaLib
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
   src =
     fetchurl {
       url = "http://repository-origin.spotify.com/pool/non-free/s/spotify-client/spotify-client_${version}_amd64.deb";
-      sha256 = "1qkyfqi6dy8sggq8kakl6y03l6w2fcxb22ya3kxb4d468bifss3v";
+      sha256 = "0vpwwla5vrx5ryx434a486l8vcgr1vxh28ri6ab4f28xrz16ipys";
     };
 
   buildInputs = [ dpkg makeWrapper ];
