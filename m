From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picgo: 3.0.5 -> 3.1.0
Date: Mon, 14 Dec 2026 10:36:08 +0000
Message-ID: <602268.patch.8251b5b7d889@nixpkgs.nixlore.dev>
In-Reply-To: <602268@nixpkgs.nixlore.dev>
References: <602268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602268/commits/8251b5b7d889b902f69b7029b5aa25d6db5607a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
index 1f2518d8de53..1df8364bc944 100644
--- a/pkgs/by-name/pi/picgo/package.nix
+++ b/pkgs/by-name/pi/picgo/package.nix
@@ -17,7 +17,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "picgo";
-  version = "3.0.5";
+  version = "3.1.0";
 
   strictDeps = true;
 
@@ -25,13 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Molunerfinn";
     repo = "PicGo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8n3Xg6ddFBeBPBfpAHMp7NmuV62utHRf9DLU53d0VE4=";
+    hash = "sha256-faZlxy8rzvDPREJ/8LTlJ+dNn4klPiP9k3v8ZWyn33g=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    hash = "sha256-Lh4Goa7zeV53UqvA2a4hrrnHaJ2LxWt+G7+K/YsMDdo=";
+    hash = "sha256-oatxhcNf5z9KS3u6ep/CW+xFszY50xtlKdykc383Fzg=";
     fetcherVersion = 5;
   };
 
