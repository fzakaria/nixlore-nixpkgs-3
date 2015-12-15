From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkt: bump version 0.12.0 -> 0.13.0
Date: Tue, 15 Dec 2015 22:05:53 +0000
Message-ID: <11755.patch.a4cd9f771a37@nixpkgs.nixlore.dev>
In-Reply-To: <11755@nixpkgs.nixlore.dev>
References: <11755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11755/commits/a4cd9f771a372af8860529b7ae9667cc2f1d1923
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/rkt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/rkt/default.nix b/pkgs/applications/virtualization/rkt/default.nix
index 6b3eb079f987..c95ccaaf0a8d 100644
--- a/pkgs/applications/virtualization/rkt/default.nix
+++ b/pkgs/applications/virtualization/rkt/default.nix
@@ -9,7 +9,7 @@ let
   stage1Flavours = [ "coreos" ];
 
 in stdenv.mkDerivation rec {
-  version = "0.12.0";
+  version = "0.13.0";
   name = "rkt-${version}";
   BUILDDIR="build-${name}";
 
@@ -17,7 +17,7 @@ in stdenv.mkDerivation rec {
       rev = "v${version}";
       owner = "coreos";
       repo = "rkt";
-      sha256 = "1qwj3a4780lqra2c6ncw86lskzqnh59fxk577hgqym4jgxxk4bbv";
+      sha256 = "1qx8bzcm5xifr9x2wa83mqz15bk2rpjqabm00wzbqixcyxra9bka";
   };
 
   stage1BaseImage = fetchurl {
