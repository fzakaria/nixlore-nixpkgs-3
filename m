From: "Radoslaw Warowny" <38085567+radraw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/qjoypad/default.nix
Date: Wed, 27 Nov 2019 12:47:00 +0000
Message-ID: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
In-Reply-To: <74330@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330/commits/f0d25fee1158a6057fcb632771d41b9764412ece
X-GitHub-Login: radraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/qjoypad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
index c25b2f0dacbc..84de638c338b 100644
--- a/pkgs/tools/misc/qjoypad/default.nix
+++ b/pkgs/tools/misc/qjoypad/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake, pkgconfig, libX11, libXtst, qtbase, qttools, qtx11extras }:
+{ lib, mkDerivation, fetchFromGitHub, cmake, pkg-config, libX11, libXtst, qtbase, qttools, qtx11extras }:
 
 mkDerivation rec {
   pname = "qjoypad";
