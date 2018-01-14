From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] why3: 0.88.1 -> 0.88.3
Date: Sun, 14 Jan 2018 06:17:47 +0000
Message-ID: <33851.patch.aee1cebda7d2@nixpkgs.nixlore.dev>
In-Reply-To: <33851@nixpkgs.nixlore.dev>
References: <33851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33851/commits/aee1cebda7d244de1aa520db409b819391adb7b7
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/why3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
index 54c8caa99d86..202d52f0cc0e 100644
--- a/pkgs/applications/science/logic/why3/default.nix
+++ b/pkgs/applications/science/logic/why3/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name    = "why3-${version}";
-  version = "0.88.1";
+  version = "0.88.3";
 
   src = fetchurl {
-    url    = https://gforge.inria.fr/frs/download.php/file/37185/why3-0.88.1.tar.gz;
-    sha256 = "1qj00963si0vdrqjp79ai27g9rr8sqvly6n6nwpga6bnss98xqkw";
+    url    = https://gforge.inria.fr/frs/download.php/file/37313/why3-0.88.3.tar.gz;
+    sha256 = "0limdqy9l5bjzwhdalcfdyh0b6laxgiphhvr4bby9p0030agssiy";
   };
 
   buildInputs = (with ocamlPackages; [
