From: "Corbin Simpson" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libcello/default.nix
Date: Thu, 07 May 2020 17:24:11 +0000
Message-ID: <87204.patch.702b855fd139@nixpkgs.nixlore.dev>
In-Reply-To: <87204@nixpkgs.nixlore.dev>
References: <87204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87204/commits/702b855fd1395eb71d26d3240aab07b043eeca29
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested by ryantm. Thanks!

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/development/libraries/libcello/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcello/default.nix b/pkgs/development/libraries/libcello/default.nix
index 5a737ec7e7c2..908c9cb15dd2 100644
--- a/pkgs/development/libraries/libcello/default.nix
+++ b/pkgs/development/libraries/libcello/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "libcello-${version}";
+  pname = "libcello";
   version = "2.1.0";
 
   src = fetchurl {
