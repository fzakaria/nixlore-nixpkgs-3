From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove accidentally committed comment
Date: Thu, 19 Feb 2015 23:24:55 +0000
Message-ID: <6465.patch.ef34a8cd30b7@nixpkgs.nixlore.dev>
In-Reply-To: <6465@nixpkgs.nixlore.dev>
References: <6465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6465/commits/ef34a8cd30b7361125912136aeceb83340e9c953
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
index 79642df144aa..278f58ac2697 100644
--- a/pkgs/development/libraries/itk/default.nix
+++ b/pkgs/development/libraries/itk/default.nix
@@ -1,7 +1,5 @@
 {stdenv, fetchurl, cmake, libX11, libuuid, xz}:
 
-#TODO let version = 4.7.1 in
-
 stdenv.mkDerivation rec {
   name = "itk-4.7.1";
 
