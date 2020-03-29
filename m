From: "Diep Pham" <me@favadi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.14 -> 1.14.1
Date: Sun, 29 Mar 2020 13:49:23 +0000
Message-ID: <83688.patch.8b30248bb680@nixpkgs.nixlore.dev>
In-Reply-To: <83688@nixpkgs.nixlore.dev>
References: <83688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83688/commits/8b30248bb680957bfb2d0c230b44fbd73950e396
X-GitHub-Login: favadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
index b8038a5d9dd0..28a680f8d76e 100644
--- a/pkgs/development/compilers/go/1.14.nix
+++ b/pkgs/development/compilers/go/1.14.nix
@@ -30,11 +30,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.14";
+  version = "1.14.1";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "12a3nzj4k4p5ica447sjfva9pvvj84a03b4xlg3mhl2nmm33wr3d";
+    sha256 = "0xkna02clggcdgl5xxwani62krnf64x6p3hk9k5v9ldh2lhmglia";
   };
 
   # perl is used for testing go vet
