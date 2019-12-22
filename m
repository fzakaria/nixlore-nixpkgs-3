From: "Ivar" <41924494+IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Update pkgs/misc/drivers/xp-pen-g430/default.nix
Date: Sun, 22 Dec 2019 17:04:54 +0000
Message-ID: <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/b6d1a7d209bd0d81de2a3ba837e5a2d16efbb736
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index 4fbdf2fb0616..c382239f26a6 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchzip, autoPatchelfHook, libusb1, libX11, libXtst, qtbase, wrapQtAppsHook, libglvnd }:
 stdenv.mkDerivation rec {
-  name = "xp-pen-G430";
+  pname = "xp-pen-G430";
   version = "20190820";
 
   src = fetchzip {
