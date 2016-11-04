From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] liblastfm: 0.3.2 -> 0.5
Date: Fri, 04 Nov 2016 02:11:40 +0000
Message-ID: <20142.patch.4e9186aaf3e5@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/4e9186aaf3e5fca2f3f5e2a774a6f23630eb5e35
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liblastfmSF/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/liblastfmSF/default.nix b/pkgs/development/libraries/liblastfmSF/default.nix
index 99f94bb82251..efe93ec02dfc 100644
--- a/pkgs/development/libraries/liblastfmSF/default.nix
+++ b/pkgs/development/libraries/liblastfmSF/default.nix
@@ -1,15 +1,15 @@
 { stdenv, fetchurl, pkgconfig, curl, openssl }:
 
 stdenv.mkDerivation rec {
-  name = "liblastfm-SF-0.3.2";
+  name = "liblastfm-SF-0.5";
 
   buildInputs = [ pkgconfig ];
 
   propagatedBuildInputs = [ curl openssl ];
 
   src = fetchurl {
-    url = "mirror://sourceforge/liblastfm/liblastfm-0.3.2.tar.gz";
-    sha256 = "1hk62giysi96h6cyjyph69nlv1v4vw45w3sx7i2m89i9aysd6qp7";
+    url = "mirror://sourceforge/liblastfm/libclastfm-0.5.tar.gz";
+    sha256 = "0hpfflvfx6r4vvsbvdc564gkby8kr07p8ma7hgpxiy2pnlbpian9";
   };
 
   meta = {
