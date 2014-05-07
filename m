From: "Chris Double" <chris.double@double.co.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update tor-browser to 3.6
Date: Wed, 07 May 2014 13:25:37 +0000
Message-ID: <2557.patch.795893cf2a9b@nixpkgs.nixlore.dev>
In-Reply-To: <2557@nixpkgs.nixlore.dev>
References: <2557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2557/commits/795893cf2a9b2392da83f5eafd1c39ee84cb94b0
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/torbrowser.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/torbrowser.nix b/pkgs/tools/security/tor/torbrowser.nix
index 2554e999e0d3..2783031896ea 100644
--- a/pkgs/tools/security/tor/torbrowser.nix
+++ b/pkgs/tools/security/tor/torbrowser.nix
@@ -20,13 +20,13 @@ let
 
 in stdenv.mkDerivation rec {
   name = "tor-browser-${version}";
-  version = "3.5";
+  version = "3.6";
 
   src = fetchurl {
     url = "https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux${bits}-${version}_en-US.tar.xz";
     sha256 = if bits == "64" then
-      "e448dc90365a88d73a6ff85347adbe763ef0f800d0cb2e7b7165d7f0646f7c41" else
-      "b0b29b4e75cd4a1aaecf7f4716216edcfc5947516744e2eaeae38bec1d03cea1";
+      "0vd5ihfwhyhrj9mplb61336gkw6r89qwmslg2h49jlqxxk7lcdcm" else
+      "1r22zwsfihs1360bb3asvy6a50nlwgwcca4v9pxrawxhd97575my";
   };
 
   patchPhase = ''
