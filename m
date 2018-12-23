From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] #52728 Palemoon 28.4.1 (from binary tarball)
Date: Sun, 23 Dec 2018 16:11:21 +0000
Message-ID: <52728.patch.ad592f04d626@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/ad592f04d626690f7c30d50d16a2062ec6ab978e
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/palemoon-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index 92d73a1a7179..e291d23465be 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -12,11 +12,11 @@ in
 
 stdenv.mkDerivation rec {
   name = "palemoon-bin-${version}";
-  version = "28.3.1";
+  version = "28.4.1";
 
   src = fetchurl {
     url = "https://linux.palemoon.org/datastore/release/palemoon-${version}.${arch}.tar.bz2";
-    sha256 = "0vfcbgsydawrhrk1x1php8ixzd2dd55iviirj9gj6l09axfynm4q";
+    sha256 = "0yp38qql84j6qv5qcflx6hk0qg838dd3va2gwn02iwhrc042mygw";
   };
   outputs = [ "out" "orig" ];
   sourceRoot = ".";
