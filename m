From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Umlet 13.1 -> 13.2
Date: Mon, 16 Feb 2015 12:01:49 +0000
Message-ID: <6365.patch.d69c9bb42ddb@nixpkgs.nixlore.dev>
In-Reply-To: <6365@nixpkgs.nixlore.dev>
References: <6365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6365/commits/d69c9bb42ddb52a87832ad764887551464d5be27
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/umlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/umlet/default.nix b/pkgs/tools/misc/umlet/default.nix
index 2ab345b6ebe2..04f3a31aa48a 100644
--- a/pkgs/tools/misc/umlet/default.nix
+++ b/pkgs/tools/misc/umlet/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   major = "13";
-  minor = "1";
+  minor = "2";
   version = "${major}.${minor}";
   name = "umlet-${version}";
 
   src = fetchurl {
     url = "http://www.umlet.com/umlet_${major}_${minor}/umlet_${version}.zip";
-    sha256 = "0s10cmx0m5vbjj6y6gn007vzx1k5dlccgafccixl43q68dva3n3a";
+    sha256 = "19jngb2sr212lh3yi43bqq2skhd9cxa8yfbfc3i6fbm2v0b7i2xf";
   };
 
   buildInputs = [ unzip ];
