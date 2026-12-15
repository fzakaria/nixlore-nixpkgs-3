From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdcat: 2.20.2 -> 2.21.0
Date: Tue, 15 Dec 2026 14:56:15 +0000
Message-ID: <602802.patch.3ac0bd03a446@nixpkgs.nixlore.dev>
In-Reply-To: <602802@nixpkgs.nixlore.dev>
References: <602802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602802/commits/3ac0bd03a4469164fc2c2d741f68ebb01a5f758f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdcat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
index 4771f048c941..0b72831329e0 100644
--- a/pkgs/by-name/md/mdcat/package.nix
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdcat";
-  version = "2.20.2";
+  version = "2.21.0";
 
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     owner = "BIRSAx2";
     repo = "mdcat";
     tag = "mdcat-${version}";
-    hash = "sha256-AVwPQeC2RYzLEf26xlr1RoNN72/JGIx/9zFaozd8+qs=";
+    hash = "sha256-9jPGv4/w2YXLSoZUUejKw03vGTTzo/qi0VRJ6NvlimM=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  cargoHash = "sha256-03V+KoN0kCsB3PyvsSxZwNWT8r+7ncFiNnhJ0H/R2tE=";
+  cargoHash = "sha256-q1ih0whasLt8ySaAbHpc0NQeLWJI6Z0I1Ojh9jrOi8w=";
 
   nativeCheckInputs = [
     # mdpick test pipes through `less -r`
