From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvfs: 0-unstable-2026-11-09 -> 0-unstable-2026-12-17
Date: Fri, 18 Dec 2026 15:14:30 +0000
Message-ID: <604253.patch.8a8047c65d8d@nixpkgs.nixlore.dev>
In-Reply-To: <604253@nixpkgs.nixlore.dev>
References: <604253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604253/commits/8a8047c65d8de32779ec728c25b7a594c26b11f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvfs/package.nix b/pkgs/by-name/op/openvfs/package.nix
index c4c1b2fa1343..bc454188adbd 100644
--- a/pkgs/by-name/op/openvfs/package.nix
+++ b/pkgs/by-name/op/openvfs/package.nix
@@ -13,7 +13,7 @@
 #
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvfs";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-17";
 
   outputs = [
     "out"
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "openvfs";
-    rev = "e3ea395145da8cfa4d16609310300982a4aeba6b";
-    hash = "sha256-pGBpWcDqKeGT8W8g84RLdKXjYyFV9AAwH/645CrPCw0=";
+    rev = "74338e7da317144cf531ee5ae0479fdb059d714f";
+    hash = "sha256-0SiN/RoF0RTLOxP7wQaV4wgKXKJpZvWbl3TxqkRAShE=";
   };
 
   __structuredAttrs = true;
