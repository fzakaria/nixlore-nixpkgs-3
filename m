From: "Robert Irelan" <rirelan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsonic: 5.2.1 -> 5.3
Date: Wed, 25 Nov 2015 17:44:11 +0000
Message-ID: <11266.patch.fbceebb2c7c1@nixpkgs.nixlore.dev>
In-Reply-To: <11266@nixpkgs.nixlore.dev>
References: <11266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11266/commits/fbceebb2c7c1dafb5f5f97da67cad6f236e483d5
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/subsonic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/misc/subsonic/default.nix b/pkgs/servers/misc/subsonic/default.nix
index 4e7ed6712da9..0a4087fd5e9e 100644
--- a/pkgs/servers/misc/subsonic/default.nix
+++ b/pkgs/servers/misc/subsonic/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, jre }:
 
-let version = "5.2.1"; in
+let version = "5.3"; in
 
 stdenv.mkDerivation rec {
   name = "subsonic-${version}";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/subsonic/subsonic-${version}-standalone.tar.gz";
-    sha256 = "523fa8357c961c1ae742a15f0ceaabdd41fcba9137c29d244957922af90ee791";
+    sha256 = "11ylg89r9dbxyas7jcyij6fpm84dixskdkahb3hdi4ig0wqwswfw";
   };
 
   inherit jre;
