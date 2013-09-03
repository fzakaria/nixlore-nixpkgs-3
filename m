From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Removing version
Date: Tue, 03 Sep 2013 19:19:46 +0000
Message-ID: <908.patch.40722d56c619@nixpkgs.nixlore.dev>
In-Reply-To: <908@nixpkgs.nixlore.dev>
References: <908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/908/commits/40722d56c619859d5e1336c32164974b6843b615
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/mozilla-plugins/fribid/default.nix       | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
index e11676ab2501..8bedd164daf2 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/fribid/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchurl, pkgconfig, lib, openssl, glib, libX11, gtk3, gettext, intltool }:
 
 stdenv.mkDerivation rec {
-  version = "1.0.2";
   name = "fribid-1.0.2";
   builder = ./builder.sh;
 
