From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: 3.3.41 -> 3.4.46
Date: Tue, 22 Sep 2015 00:01:37 +0000
Message-ID: <9988.patch.8bb71e992c07@nixpkgs.nixlore.dev>
In-Reply-To: <9988@nixpkgs.nixlore.dev>
References: <9988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9988/commits/8bb71e992c07136d0ee5ba9f8f5296aa3916150d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/maim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/maim/default.nix b/pkgs/tools/graphics/maim/default.nix
index 425fa5fb6cd2..fe812eac7d4b 100644
--- a/pkgs/tools/graphics/maim/default.nix
+++ b/pkgs/tools/graphics/maim/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   name = "maim-${version}";
-  version = "3.3.41";
+  version = "3.4.46";
 
   src = fetchurl {
     url = "https://github.com/naelstrof/maim/archive/v${version}.tar.gz";
-    sha256 = "12p9zd4skxds26hicy6hrxkxnhbqv1c5ys1h6jchaypvwdggcgnc";
+    sha256 = "04gb858g0rrvdiva2dxwsfd7dmq62r67irnc8cpd0r02hr92dr6n";
   };
 
   buildInputs = [ cmake gengetopt imlib2 libXrandr libXfixes ]
