From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitpulsar: 1.4.0 -> 1.5.0
Date: Tue, 15 Dec 2026 22:49:14 +0000
Message-ID: <602984.patch.490f253b74d0@nixpkgs.nixlore.dev>
In-Reply-To: <602984@nixpkgs.nixlore.dev>
References: <602984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602984/commits/490f253b74d09f76b74ceea452f33cbd9eb1a372
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitpulsar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
index a4080bff458b..e4fc14d9ae2a 100644
--- a/pkgs/by-name/gi/gitpulsar/package.nix
+++ b/pkgs/by-name/gi/gitpulsar/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitpulsar";
-  version = "1.4.0";
+  version = "1.5.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage rec {
     owner = "ilshat-apps";
     repo = "gitpulsar";
     tag = "v${version}";
-    hash = "sha256-+b6zpTw9m8VSTLeNIx02VBJVVosgmqAy69rnUaIUATY=";
+    hash = "sha256-2cKeMzw9dJJL4+Sw0py+kVh/aFMxHNlsXu7xP5SUHVo=";
   };
 
-  cargoHash = "sha256-68YPufrOqhqfRWvrgz5MOqpfeSsynVyHy9gjlIIqdT0=";
+  cargoHash = "sha256-e60zjwGQDICgWh8l4QiSTJJ8uvvgqcv6XbjiHzjcWdg=";
 
   nativeBuildInputs = [
     pkg-config
