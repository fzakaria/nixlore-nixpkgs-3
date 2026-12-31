From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-discord-presence: 0.12.0 -> 0.13.1
Date: Thu, 31 Dec 2026 18:57:11 +0000
Message-ID: <609924.patch.1329ee4dafab@nixpkgs.nixlore.dev>
In-Reply-To: <609924@nixpkgs.nixlore.dev>
References: <609924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609924/commits/1329ee4dafabc30bc9ee7e1e8f099d54e5ac3da6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-discord-presence/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
index 3960aad753b1..71d88de705ea 100644
--- a/pkgs/by-name/ze/zed-discord-presence/package.nix
+++ b/pkgs/by-name/ze/zed-discord-presence/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-discord-presence";
-  version = "0.12.0";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "xhyrom";
     repo = "zed-discord-presence";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E/W3HeQMvHuGgGI21It0nqsKUwCLrVmLGf3bSa8arwU=";
+    hash = "sha256-eDJDMbn7sfzhkya3TyQrDEZUJFYsmuHGHlW4tlOdekk=";
   };
 
   cargoBuildFlags = [ "--package=discord-presence-lsp" ];
-  cargoHash = "sha256-oSUrQ6d5A4grI69j0NBr06WtIUnwV9AEkZuqW2IzKSQ=";
+  cargoHash = "sha256-BPTebc34K6OlzYjy57MpY60zuEveqagZ0gouLnrEdlc=";
 
   nativeBuildInputs = [ pkg-config ];
 
