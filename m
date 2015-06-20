From: "Susan Potter" <me@susanpotter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: update 7.42.1 -> 7.43 (version bump)
Date: Sat, 20 Jun 2015 02:22:33 +0000
Message-ID: <8427.patch.3cbfa5762b0b@nixpkgs.nixlore.dev>
In-Reply-To: <8427@nixpkgs.nixlore.dev>
References: <8427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8427/commits/3cbfa5762b0b55bfe18f0a331d2c219ad8168bbf
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog for curl version update can be found here:
http://curl.haxx.se/changes.html#7_43_0
---
 pkgs/tools/networking/curl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 28f28c9a4f93..d0d7de1ffb29 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -16,7 +16,7 @@ assert scpSupport -> libssh2 != null;
 assert c-aresSupport -> c-ares != null;
 
 stdenv.mkDerivation rec {
-  name = "curl-7.42.1";
+  name = "curl-7.43";
 
   src = fetchurl {
     url = "http://curl.haxx.se/download/${name}.tar.bz2";
