From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot: 2.2.0 -> 2.4.2
Date: Wed, 18 Nov 2015 10:15:37 +0000
Message-ID: <11119.patch.173a0d02a037@nixpkgs.nixlore.dev>
In-Reply-To: <11119@nixpkgs.nixlore.dev>
References: <11119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11119/commits/173a0d02a037b629365aff57dcdaacc20017003f
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/boot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/boot/default.nix b/pkgs/development/tools/build-managers/boot/default.nix
index 99a11e9fbf75..fbe8f02a515c 100644
--- a/pkgs/development/tools/build-managers/boot/default.nix
+++ b/pkgs/development/tools/build-managers/boot/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, makeWrapper, jdk }:
 
 stdenv.mkDerivation rec {
-  version = "2.2.0";
+  version = "2.4.2";
   name = "boot-${version}";
 
   src = fetchurl {
     url = "https://github.com/boot-clj/boot/releases/download/${version}/boot.sh";
-    sha256 = "0czavpdhmpgp20vywf326ix1f94dky51mqiwyblrmrd33d89qz9f";
+    sha256 = "8c045823c042e612d140528b4be136fcfa8bf1f1df390906bffcee6df46ca7a1";
   };
 
   inherit jdk;
