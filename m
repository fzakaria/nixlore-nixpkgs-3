From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraries/bullet: Bump version 2.80 -> 2.82
Date: Thu, 29 Jan 2015 12:55:07 +0000
Message-ID: <6053.patch.41d53e9c9488@nixpkgs.nixlore.dev>
In-Reply-To: <6053@nixpkgs.nixlore.dev>
References: <6053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6053/commits/41d53e9c94885cbf9e7ea9d9dff333bb2027a213
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Edward O'Callaghan <eocallaghan@alterapraxis.com>
---
 pkgs/development/libraries/bullet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/bullet/default.nix b/pkgs/development/libraries/bullet/default.nix
index 6320dd58e4c6..c22d78fdd26c 100644
--- a/pkgs/development/libraries/bullet/default.nix
+++ b/pkgs/development/libraries/bullet/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, cmake, mesa, freeglut }:
 
 stdenv.mkDerivation rec {
-  name = "bullet-2.80"; # vdrift 2012-07-22 doesn't build with 2.81
+  name = "bullet-2.82"; # vdrift 2012-07-22 doesn't build with 2.81
   rev = "2531";
   src = fetchurl {
     url = "http://bullet.googlecode.com/files/${name}-rev${rev}.tgz";
