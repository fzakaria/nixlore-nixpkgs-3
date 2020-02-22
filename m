From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtelnet: 0.21+45f2d5c -> 0.23
Date: Sat, 22 Feb 2020 12:57:25 +0000
Message-ID: <80798.patch.1ad4e5964943@nixpkgs.nixlore.dev>
In-Reply-To: <80798@nixpkgs.nixlore.dev>
References: <80798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80798/commits/1ad4e5964943df54354dce76f78eb9fe7ac0973e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtelnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtelnet/default.nix b/pkgs/development/libraries/libtelnet/default.nix
index 043acee0cfeb..35bc13d8b455 100644
--- a/pkgs/development/libraries/libtelnet/default.nix
+++ b/pkgs/development/libraries/libtelnet/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "libtelnet";
-  version = "0.21+45f2d5c";
+  version = "0.23";
 
   src = fetchFromGitHub {
     owner = "seanmiddleditch";
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Simple RFC-complient TELNET implementation as a C library";
-    homepage = https://github.com/seanmiddleditch/libtelnet;
+    homepage = "https://github.com/seanmiddleditch/libtelnet";
     license = stdenv.lib.licenses.publicDomain;
     maintainers = [ stdenv.lib.maintainers.tomberek ];
     platforms = stdenv.lib.platforms.linux;
