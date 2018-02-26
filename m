From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update pkgs/tools/misc/x11idle/default.nix
Date: Mon, 26 Feb 2018 15:50:12 +0000
Message-ID: <35676.patch.f8b0e53f768a@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676/commits/f8b0e53f768a3f94ccf283faba45a3c71cf5bca9
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Enteee <ducksource@duckpond.ch>
---
 pkgs/tools/misc/x11idle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 64b73f226640..70b248c995b9 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, xlibs, fetchurl, libXScrnSaver, libX11 }:
+{ stdenv, fetchurl, libXScrnSaver, libX11 }:
 
 stdenv.mkDerivation rec {
 
