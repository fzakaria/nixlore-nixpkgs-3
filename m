From: "Jeremy Apthorp" <nornagon@nornagon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update miniflux to 2.0.13
Date: Wed, 19 Dec 2018 07:10:36 +0000
Message-ID: <52517.patch.9ce29e87a4a7@nixpkgs.nixlore.dev>
In-Reply-To: <52517@nixpkgs.nixlore.dev>
References: <52517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52517/commits/9ce29e87a4a7471f10030b626171a8fc84b7d2da
X-GitHub-Login: nornagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for unix socket listening, amongst other things :)
---
 pkgs/servers/miniflux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index 80fb5575e4d4..910b2aa2c02a 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -5,7 +5,7 @@
 
 buildGoPackage rec {
   name = "miniflux-${version}";
-  version = "2.0.12";
+  version = "2.0.13";
 
   goPackagePath = "miniflux.app";
 
@@ -13,7 +13,7 @@ buildGoPackage rec {
     owner = "miniflux";
     repo = "miniflux";
     rev = "refs/tags/${version}";
-    sha256 = "13d1dwcwig7b5phymgxqm227k5l3zzzvx997cywarbl953ji2y1d";
+    sha256 = "16c9jszrz3153kr0xyj7na09hpqvnjsrmsbic7qkp5a9aa839b9s";
   };
     
   goDeps = ./deps.nix;
