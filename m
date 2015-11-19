From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Updated to 1.0.5
Date: Thu, 19 Nov 2015 14:40:44 +0000
Message-ID: <11152.patch.99781bc32008@nixpkgs.nixlore.dev>
In-Reply-To: <11152@nixpkgs.nixlore.dev>
References: <11152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11152/commits/99781bc320088d0457ff4ab6034a57b61fbac00b
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtpass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
index 39cd5530bf48..b1ada554514d 100644
--- a/pkgs/applications/misc/qtpass/default.nix
+++ b/pkgs/applications/misc/qtpass/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "qtpass-${version}";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchurl {
     url = "https://github.com/IJHack/qtpass/archive/v${version}.tar.gz";
-    sha256 = "c6bcb1792f22c48844b49c5bd05f3bf5c1c2ebad249246797a273383c9f08f8c";
+    sha256 = "0c07bd1eb9e5336c0225f891e5b9a9df103f218619cf7ec6311edf654e8db281";
   };
 
   buildInputs = [ git gnupg makeWrapper pass qt5.base ];
