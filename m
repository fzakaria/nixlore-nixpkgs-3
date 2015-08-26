From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] openh264: fix license
Date: Wed, 26 Aug 2015 20:20:39 +0000
Message-ID: <9462.patch.74ce1df8f544@nixpkgs.nixlore.dev>
In-Reply-To: <9462@nixpkgs.nixlore.dev>
References: <9462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9462/commits/74ce1df8f54436ffb8bd08adfc4c7d0466a9283c
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openh264/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openh264/default.nix b/pkgs/development/libraries/openh264/default.nix
index ff6582ca7a7c..76188d484f91 100644
--- a/pkgs/development/libraries/openh264/default.nix
+++ b/pkgs/development/libraries/openh264/default.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "A codec library which supports H.264 encoding and decoding";
     homepage = http://www.openh264.org;
-    license = stdenv.licenses.bsd2;
+    license = stdenv.lib.licenses.bsd2;
   };
 }
