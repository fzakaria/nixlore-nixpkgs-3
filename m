From: "Ales Huzik" <me@aguzik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig: 2.1.3 -> 2.2.2
Date: Fri, 15 Dec 2017 06:15:04 +0000
Message-ID: <32698.patch.ab2621605a99@nixpkgs.nixlore.dev>
In-Reply-To: <32698@nixpkgs.nixlore.dev>
References: <32698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32698/commits/ab2621605a990e8884e07af772406befa964efbf
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/default.nix b/pkgs/applications/audio/bitwig-studio/default.nix
index c597e42eaa6d..bc87254cf183 100644
--- a/pkgs/applications/audio/bitwig-studio/default.nix
+++ b/pkgs/applications/audio/bitwig-studio/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   name = "bitwig-studio-${version}";
-  version = "2.1.3";
+  version = "2.2.2";
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
-    sha256 = "0blfw7dayl1wzys11mdixlkbr1p1d5rnwrvim1hblfpnw2zmlslb";
+    sha256 = "1x4wka32xlygmhdh9rb15s37zh5qjrgap2qk35y34c52lf5aak22";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper ];
