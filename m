From: "Emanuele \"Lele\" Calo" <emanuele.lele.calo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratspeak: 2.0.2 -> 2.0.3
Date: Fri, 25 Dec 2026 20:32:09 +0000
Message-ID: <607370.patch.9ca82e5af8df@nixpkgs.nixlore.dev>
In-Reply-To: <607370@nixpkgs.nixlore.dev>
References: <607370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607370/commits/9ca82e5af8df6e648046affe8e1d915c19cd680a
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ratspeak/Ratspeak/releases/tag/v2.0.3
---
 pkgs/by-name/ra/ratspeak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 4a4ba45c78d8..b7dd762f8144 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratspeak";
-  version = "2.0.2";
+  version = "2.0.3";
   __structuredAttrs = true;
 
   srcs = [
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       owner = "ratspeak";
       repo = "Ratspeak";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-iu5bXZz7j+Vqe1hGJuXtzYUIf0spkvwjb+LGYoEwfjM=";
+      hash = "sha256-zBttkRJLNSUnaFdYKFhtBOfnFeSDrNyfy3gOBOVeHvw=";
     })
   ]
   # ratspeak-core and the protocol crates are path dependencies resolved from
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "ratspeak";
 
-  cargoHash = "sha256-YwrV5Z7tJvSUS0iQ5R8uf4i98gAiPu3pgIje7allWRs=";
+  cargoHash = "sha256-MfPOalffc+EQE3fLEB6Hx9be94gVI/HAeRHhGZP8vn0=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
