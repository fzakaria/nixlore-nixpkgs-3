From: "Dries Van Daele" <dries_van_daele@telenet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove some whitelines
Date: Mon, 23 Sep 2013 13:50:54 +0000
Message-ID: <1002.patch.f93daff6a3cf@nixpkgs.nixlore.dev>
In-Reply-To: <1002@nixpkgs.nixlore.dev>
References: <1002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1002/commits/f93daff6a3cf88d47544a710ee0dda8a79afd0dd
X-GitHub-Login: DriesVanDaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/clientlib.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/mpd/clientlib.nix b/pkgs/servers/mpd/clientlib.nix
index 36d8a73df511..612ec0456f2a 100644
--- a/pkgs/servers/mpd/clientlib.nix
+++ b/pkgs/servers/mpd/clientlib.nix
@@ -1,8 +1,6 @@
 { stdenv, fetchurl, doxygen }:
 
 stdenv.mkDerivation rec {
-
-
   version = "${passthru.majorVersion}.${passthru.minorVersion}";
   name = "libmpdclient-${version}";
 
