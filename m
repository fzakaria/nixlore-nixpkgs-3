From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micropolis: 2010-12-18 -> 20100418
Date: Fri, 09 Mar 2018 08:33:48 +0000
Message-ID: <36617.patch.95e64dcb30f1@nixpkgs.nixlore.dev>
In-Reply-To: <36617@nixpkgs.nixlore.dev>
References: <36617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36617/commits/95e64dcb30f1d467124f9ba9d3e409d72dccaa89
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- Warning: no binary found that responded to help or version flags. (This warning appears even if the package isn't expected to have binaries.)
- found 20100418 with grep in /nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418
---
 pkgs/games/micropolis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/micropolis/default.nix b/pkgs/games/micropolis/default.nix
index 5c91911acaf5..93b7c935c155 100644
--- a/pkgs/games/micropolis/default.nix
+++ b/pkgs/games/micropolis/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, libX11, libXpm, libXext, xextproto, byacc }:
 
 stdenv.mkDerivation {
-  name = "micropolis-2010-12-18"; # version from the patch timestamp
+  name = "micropolis-20100418"; # version from the patch timestamp
 
   src = fetchurl {
     url = http://www.donhopkins.com/home/micropolis/micropolis-activity-source.tgz;
-    sha256 = "1b3c72dc3680a34b5fc5a740a6fb5cfc0b8775514da8ab7bb3b2965b20d4f8bc";
+    sha256 = "1g7qshh5p5mjndxspa2da5sqf2zwbkxsch57qmglp8w06vf74g0v";
   };
 
   patches =
