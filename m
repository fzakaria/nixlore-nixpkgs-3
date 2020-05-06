From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] themix-gui: add missing dependency to lib
Date: Wed, 06 May 2020 04:52:47 +0000
Message-ID: <87054.patch.0dbe4c933078@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/0dbe4c933078170ae2a1d7a5f9e49ab373850486
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/gui/unwrapped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
index 31e07d1145a3..2d93ac7032e1 100644
--- a/pkgs/applications/misc/themix/gui/unwrapped.nix
+++ b/pkgs/applications/misc/themix/gui/unwrapped.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, wrapGAppsHook, python3, gettext
+{ lib, stdenv, fetchFromGitHub, wrapGAppsHook, python3, gettext
 , gtk3, gobject-introspection, hicolor-icon-theme
 }:
 
