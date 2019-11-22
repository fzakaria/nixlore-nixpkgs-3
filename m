From: "Dmitry Olyenyov" <dmitry.olyenyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/geometry/netgen-mesher/default.nix
Date: Fri, 22 Nov 2019 19:46:00 +0000
Message-ID: <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
In-Reply-To: <73932@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932/commits/bcf876e73924a9a6a86e96567ac8cb907a82e1bc
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/geometry/netgen-mesher/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/geometry/netgen-mesher/default.nix b/pkgs/applications/science/geometry/netgen-mesher/default.nix
index 9fedfc4f69f0..9ebfd9649d7c 100644
--- a/pkgs/applications/science/geometry/netgen-mesher/default.nix
+++ b/pkgs/applications/science/geometry/netgen-mesher/default.nix
@@ -1,6 +1,5 @@
 { stdenv, opencascade, fetchFromGitHub, cmake, python3, tcl, tk, libjpeg, zlib, mesa, libGLU, xorg, ffmpeg }:
 
-
 stdenv.mkDerivation rec {
   pname = "netgen-mesher";
 
