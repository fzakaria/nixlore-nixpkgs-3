From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] removed out with stdenv.lib, wasn't used
Date: Tue, 01 Oct 2013 15:13:32 +0000
Message-ID: <1032.patch.520f81b41c62@nixpkgs.nixlore.dev>
In-Reply-To: <1032@nixpkgs.nixlore.dev>
References: <1032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1032/commits/520f81b41c621f4acd6196e2bb8f49393c357148
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/bgs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/X11/bgs/default.nix b/pkgs/tools/X11/bgs/default.nix
index 8b673f559158..676cd2accdb3 100644
--- a/pkgs/tools/X11/bgs/default.nix
+++ b/pkgs/tools/X11/bgs/default.nix
@@ -1,7 +1,5 @@
 {stdenv, fetchurl, libX11, libXinerama, imlib2}:
 
-with stdenv.lib;
-
 stdenv.mkDerivation rec {
 
   name = "bgs-${version}";
