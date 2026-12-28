From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotfindskitten: 2.8284271.702 -> 3.0000000.726
Date: Mon, 28 Dec 2026 11:12:44 +0000
Message-ID: <608418.patch.e4f4adc24f06@nixpkgs.nixlore.dev>
In-Reply-To: <608418@nixpkgs.nixlore.dev>
References: <608418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608418/commits/e4f4adc24f0638fc332118fd35cfa74699f37334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robotfindskitten/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/robotfindskitten/package.nix b/pkgs/by-name/ro/robotfindskitten/package.nix
index d1a5520c2d50..6eca0d66c70f 100644
--- a/pkgs/by-name/ro/robotfindskitten/package.nix
+++ b/pkgs/by-name/ro/robotfindskitten/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "robotfindskitten";
-  version = "2.8284271.702";
+  version = "3.0000000.726";
 
   src = fetchFromGitHub {
     owner = "robotfindskitten";
     repo = "robotfindskitten";
     rev = finalAttrs.version;
-    hash = "sha256-z6//Yfp3BtJAtUdY05m1eKVrTdH19MvK7LZOwX5S1CM=";
+    hash = "sha256-N5mdO9RNVI+d7OCZzzGcPLVpWVqL43R8g82Hu9QnApU=";
   };
 
   outputs = [
