From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] themix-theme-oomox: add missing dependency to lib
Date: Wed, 06 May 2020 04:52:51 +0000
Message-ID: <87054.patch.ae47ca361d56@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/ae47ca361d5647abe11a1cf24f71855b178e6a15
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/theme-oomox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
index e181bd1ddceb..9b60f37103fc 100644
--- a/pkgs/applications/misc/themix/theme-oomox/default.nix
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, python3, bc, sassc, glib, libxml2, gdk-pixbuf
+{ lib, stdenv, fetchFromGitHub, python3, bc, sassc, glib, libxml2, gdk-pixbuf
 , gtk-engine-murrine
 , fetchpatch
 }:
