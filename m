From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosh: 1.2.4 -> 1.2.5
Date: Sun, 20 Sep 2015 13:42:15 +0000
Message-ID: <9958.patch.e8c6b2d0e69a@nixpkgs.nixlore.dev>
In-Reply-To: <9958@nixpkgs.nixlore.dev>
References: <9958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9958/commits/e8c6b2d0e69ab443def238015028180e509ea8f1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mosh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
index 5209e58ff246..ec2f8d78dc67 100644
--- a/pkgs/tools/networking/mosh/default.nix
+++ b/pkgs/tools/networking/mosh/default.nix
@@ -2,11 +2,11 @@
 , makeWrapper, perl, openssl }:
 
 stdenv.mkDerivation rec {
-  name = "mosh-1.2.4";
+  name = "mosh-1.2.5";
 
   src = fetchurl {
     url = "http://mosh.mit.edu/${name}.tar.gz";
-    sha256 = "0inzfmqrab3n97m7rrmhd4xh3hjz0xva2sfl5m06w11668r0skg7";
+    sha256 = "1qsb0y882yfgwnpy6f98pi5xqm6kykdsrxzvaal37hs7szjhky0s";
   };
 
   buildInputs = [ boost protobuf ncurses zlib pkgconfig IOTty makeWrapper perl openssl ];
