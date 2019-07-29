From: "vitaliizinchenko" <dev.Zinchenko.Vitalii@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libelf: change url
Date: Mon, 29 Jul 2019 21:38:53 +0000
Message-ID: <65576.patch.78217adc9212@nixpkgs.nixlore.dev>
In-Reply-To: <65576@nixpkgs.nixlore.dev>
References: <65576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65576/commits/78217adc9212abcd3d02c856bdc4165487a31b19
X-GitHub-Login: vitalii-zinchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current url is broken
---
 pkgs/development/libraries/libelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index 5105bf7e73f0..b168dd9bb566 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   name = "libelf-0.8.13";
 
   src = fetchurl {
-    url = "http://www.mr511.de/software/${name}.tar.gz";
+    url = "https://fossies.org/linux/misc/old/${name}.tar.gz";
     sha256 = "0vf7s9dwk2xkmhb79aigqm0x0yfbw1j0b9ksm51207qwr179n6jr";
   };
 
