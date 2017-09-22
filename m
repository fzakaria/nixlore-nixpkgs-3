From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] libwebsockets: fix eval
Date: Fri, 22 Sep 2017 15:05:42 +0000
Message-ID: <29669.patch.841b32a49eb3@nixpkgs.nixlore.dev>
In-Reply-To: <29669@nixpkgs.nixlore.dev>
References: <29669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29669/commits/841b32a49eb36e32a5569dd6beb4426f7a38cec0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d423da7cc696f6a307dca72ca9634ac1ee0ecc4)
---
 pkgs/development/libraries/libwebsockets/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index dbcbf550c13f..0953a915a2c8 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
       throughput in both directions.
     '';
     homepage = https://libwebsockets.org/trac/libwebsockets;
-    license = stdenv.lib.licenses.lgpl;
+    license = stdenv.lib.licenses.lgpl21;
     maintainers = [ ];
     platforms = stdenv.lib.platforms.all;
   };
