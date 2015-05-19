From: "Chris Double" <chris.double@double.co.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update to tor 0.2.6.7
Date: Tue, 19 May 2015 03:00:55 +0000
Message-ID: <7901.patch.49d947660814@nixpkgs.nixlore.dev>
In-Reply-To: <7901@nixpkgs.nixlore.dev>
References: <7901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7901/commits/49d9476608144f9657632b27ac99a9a64d5892ed
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index 603dd05fc659..3e7d5e0e920c 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, libevent, openssl, zlib, torsocks }:
 
 stdenv.mkDerivation rec {
-  name = "tor-0.2.5.12";
+  name = "tor-0.2.6.7";
 
   src = fetchurl {
     url = "https://archive.torproject.org/tor-package-archive/${name}.tar.gz";
-    sha256 = "0j9byw3i2b7ji88vsqwmsxxg2nlxwkk45k5qbc1y7hdlzvzxl3sm";
+    sha256 = "0v4yp29cxzb4zjpbqg97vs8q3qnhmk05wn9xilmb5l9faj5fhawc";
   };
 
   # Note: torsocks is specified as a dependency, as the distributed
