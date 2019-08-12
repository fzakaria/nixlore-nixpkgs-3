From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] seadrive-gui: remove unused arguments
Date: Mon, 12 Aug 2019 20:14:32 +0000
Message-ID: <66540.patch.20683327e161@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/20683327e1610d468b066d4e105d5a0ce0e97eb1
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-gui/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index 0eff8af0a52e..78ae10eb8f7c 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -4,17 +4,14 @@
 , pkgconfig
 , stdenv
 # Package dependencies
-, jansson
 , libsearpc
 , libselinux
 , libsepol
 , libuuid
 , pcre
-, qtbase
 , qttools
 , qtwebengine
 , seadrive-daemon
-, sqlite
 }:
 
 stdenv.mkDerivation rec {
