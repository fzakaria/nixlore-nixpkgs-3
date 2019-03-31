From: "Brice Waegeneire" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brig: 0.3.0 -> 0.4.1
Date: Sun, 31 Mar 2019 10:52:10 +0000
Message-ID: <58612.patch.bbabe2f65a74@nixpkgs.nixlore.dev>
In-Reply-To: <58612@nixpkgs.nixlore.dev>
References: <58612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58612/commits/bbabe2f65a74e55d1937604b1e8040d8b63d8fed
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/brig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/brig/default.nix b/pkgs/applications/networking/brig/default.nix
index b86cb7d3dd92..8b7bc0bb899a 100644
--- a/pkgs/applications/networking/brig/default.nix
+++ b/pkgs/applications/networking/brig/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "brig-${version}";
-  version = "0.3.0";
+  version = "0.4.1";
   rev = "v${version}";
 
   goPackagePath = "github.com/sahib/brig";
@@ -12,7 +12,7 @@ buildGoPackage rec {
     owner = "sahib";
     repo = "brig";
     inherit rev;
-    sha256 = "01hpb6cvq8cw21ka74jllggkv5pavc0sbl1207x32gzxslw3gsvy";
+    sha256 = "0gi39jmnzqrgj146yw8lcmgmvzx7ii1dgw4iqig7kx8c0jiqi600";
   };
 
   meta = with stdenv.lib; {
