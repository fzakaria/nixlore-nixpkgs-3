From: =?utf-8?q?Tomasz_Czy=C5=BC?= <tomasz.czyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usb_modeswitch: 2.2.1 -> 2.3.0
Date: Wed, 23 Mar 2016 01:01:58 +0000
Message-ID: <14133.patch.afdfbd6f72ea@nixpkgs.nixlore.dev>
In-Reply-To: <14133@nixpkgs.nixlore.dev>
References: <14133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14133/commits/afdfbd6f72ea2f1d594b4609b659660a8d3c8e6e
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/usb-modeswitch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/usb-modeswitch/default.nix b/pkgs/development/tools/misc/usb-modeswitch/default.nix
index cc28b011829c..d255674daf3b 100644
--- a/pkgs/development/tools/misc/usb-modeswitch/default.nix
+++ b/pkgs/development/tools/misc/usb-modeswitch/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, pkgconfig, libusb1 }:
 
 let
-   version = "2.2.1";
+   version = "2.3.0";
 in
 
 stdenv.mkDerivation rec {
