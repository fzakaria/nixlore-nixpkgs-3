From: "Longrin Wischnewski" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: bump 0.98.4 to 0.98.5
Date: Sat, 22 Nov 2014 08:52:12 +0000
Message-ID: <5082.patch.a8bce0cf73f3@nixpkgs.nixlore.dev>
In-Reply-To: <5082@nixpkgs.nixlore.dev>
References: <5082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5082/commits/a8bce0cf73f314471599092a7cb2bd93efcfc642
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/clamav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
index 6cbc82b26953..1a76008f8894 100644
--- a/pkgs/tools/security/clamav/default.nix
+++ b/pkgs/tools/security/clamav/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, zlib, bzip2, libiconvOrNull, libxml2, openssl, ncurses, curl }:
 stdenv.mkDerivation rec {
   name = "clamav-${version}";
-  version = "0.98.4";
+  version = "0.98.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/clamav/clamav-${version}.tar.gz";
-    sha256 = "071yzamalj3rf7kl2jvc35ipnk1imdkq5ylbb8whyxfgmd3nf06k";
+    sha256 = "0kdaimnbbb0hymg7d15a3iwk17r8555nyzr3d1j96cwhzbakfbww";
   };
 
   buildInputs = [ zlib bzip2 libxml2 openssl ncurses curl ]
