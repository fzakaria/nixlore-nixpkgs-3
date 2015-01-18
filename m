From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pshs: 0.2.5 -> 0.2.6
Date: Sun, 18 Jan 2015 02:01:29 +0000
Message-ID: <5821.patch.2a338357f312@nixpkgs.nixlore.dev>
In-Reply-To: <5821@nixpkgs.nixlore.dev>
References: <5821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5821/commits/2a338357f312fbf3df77b3bade7d229cc5eacccd
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/pshs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/pshs/default.nix b/pkgs/servers/http/pshs/default.nix
index 2977aa819fd0..141f58417fb6 100644
--- a/pkgs/servers/http/pshs/default.nix
+++ b/pkgs/servers/http/pshs/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, pkgconfig, libevent, file, qrencode }:
 
 let
-  version = "0.2.5";
+  version = "0.2.6";
 in stdenv.mkDerivation {
   name = "pshs-${version}";
 
   src = fetchurl {
     url = "https://www.bitbucket.org/mgorny/pshs/downloads/pshs-${version}.tar.bz2";
-    sha256 = "1lbybww9b74a9ssrii15w6qby0d66j367kara7kmfhakpv8jsvyh";
+    sha256 = "0n8l5sjnwjqjmw0jzg3hb93n6npg2wahmdg1zrpsw8fyh9ggjg4g";
   };
 
   buildInputs = [ pkgconfig libevent file qrencode ];
