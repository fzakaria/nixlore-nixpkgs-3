From: "Jaka Kranjc" <smgl+nix@lynxlynx.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemrb: bumped to 0.8.1
Date: Sun, 24 Aug 2014 15:56:36 +0000
Message-ID: <3763.patch.37ad26e5968f@nixpkgs.nixlore.dev>
In-Reply-To: <3763@nixpkgs.nixlore.dev>
References: <3763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3763/commits/37ad26e5968f6c9eefcf9d59c6b9bc66b7e3b3e9
X-GitHub-Login: lynxlynxlynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gemrb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/gemrb/default.nix b/pkgs/games/gemrb/default.nix
index 31fdb881d0e2..dc89e405e24e 100644
--- a/pkgs/games/gemrb/default.nix
+++ b/pkgs/games/gemrb/default.nix
@@ -3,11 +3,11 @@
 assert stdenv.gcc.libc != null;
 
 stdenv.mkDerivation rec {
-  name = "gemrb-0.8.0.1";
+  name = "gemrb-0.8.1";
   
   src = fetchurl {
     url = "mirror://sourceforge/gemrb/${name}.tar.gz";
-    sha256 = "0v9iypls4iawnfkc91hcdnmc4vyg3ix7v7lmw3knv73q145v0ksd";
+    sha256 = "1g68pc0x4azy6zm5y7813g0qky96q796si9v3vafiy7sa8ph49kl";
   };
 
   buildInputs = [ cmake python openal SDL zlib libpng libvorbis ];
