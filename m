From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] #52728 Palemoon 28.3.1 (from binary tarball)
Date: Sun, 23 Dec 2018 16:11:20 +0000
Message-ID: <52728.patch.c3a1ce92764b@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/c3a1ce92764b88ec72d79a4fffcca847982b0fec
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/palemoon-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index e6296d786a91..92d73a1a7179 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -12,11 +12,11 @@ in
 
 stdenv.mkDerivation rec {
   name = "palemoon-bin-${version}";
-  version = "28.3.0";
+  version = "28.3.1";
 
   src = fetchurl {
     url = "https://linux.palemoon.org/datastore/release/palemoon-${version}.${arch}.tar.bz2";
-    sha256 = "1s1mjsg0y8lzj6f8qxyakdz0xd2ip43pi0i2psk4fkvc7rjvpn0x";
+    sha256 = "0vfcbgsydawrhrk1x1php8ixzd2dd55iviirj9gj6l09axfynm4q";
   };
   outputs = [ "out" "orig" ];
   sourceRoot = ".";
