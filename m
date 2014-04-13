From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <ertesx@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassx: Renamed KeePassX 2.0 to keepassx2.
Date: Sun, 13 Apr 2014 01:35:12 +0000
Message-ID: <2233.patch.a0886ae02432@nixpkgs.nixlore.dev>
In-Reply-To: <2233@nixpkgs.nixlore.dev>
References: <2233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2233/commits/a0886ae0243229e71e147c759efabb61c056ac5a
X-GitHub-Login: ertes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/2.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassx/2.0.nix b/pkgs/applications/misc/keepassx/2.0.nix
index 6d54032bb385..1a79af7cb577 100644
--- a/pkgs/applications/misc/keepassx/2.0.nix
+++ b/pkgs/applications/misc/keepassx/2.0.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, cmake, libgcrypt, qt4, xlibs, ... }:
 
 stdenv.mkDerivation {
-  name = "keepassx-2.0alpha5";
+  name = "keepassx2-2.0alpha5";
   src = fetchurl {
     url = "https://github.com/keepassx/keepassx/archive/2.0-alpha5.tar.gz";
     sha256 = "1vxj306zhrr38mvsy3vpjlg6d0xwlcvsi3l69nhhwzkccsc4smfm";
