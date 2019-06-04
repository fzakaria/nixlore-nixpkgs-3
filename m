From: "guserav" <erik.zeiske@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python37Packages.py3status: Drop unused arguments
Date: Tue, 04 Jun 2019 03:42:09 +0000
Message-ID: <62645.patch.7dca67ac1254@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645/commits/7dca67ac1254fc94f448ff83767ac14649efa5a4
X-GitHub-Login: guserav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/development/python-modules/py3status/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 9dc81f9f43ac..d64b8f91fdb5 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , requests
 , pytz
 , tzlocal
@@ -10,15 +9,11 @@
 , pygobject3
 , pyserial
 , makeWrapper
-
 , file
 , acpi
 , coreutils
 , alsaUtils
-, i3
-, procps
 , lm_sensors
-, libnotify
 , xorg
 }:
 let
