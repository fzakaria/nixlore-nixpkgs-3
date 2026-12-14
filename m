From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wit-bindgen: 0.64.0 -> 0.64.1
Date: Mon, 14 Dec 2026 04:49:16 +0000
Message-ID: <602183.patch.8f00f25972ef@nixpkgs.nixlore.dev>
In-Reply-To: <602183@nixpkgs.nixlore.dev>
References: <602183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602183/commits/8f00f25972efaa60032805f7620f603b9587e8d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wit-bindgen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wit-bindgen/package.nix b/pkgs/by-name/wi/wit-bindgen/package.nix
index 1eb75d1625ed..ddea7791d1e1 100644
--- a/pkgs/by-name/wi/wit-bindgen/package.nix
+++ b/pkgs/by-name/wi/wit-bindgen/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wit-bindgen";
-  version = "0.64.0";
+  version = "0.64.1";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "bytecodealliance";
     repo = "wit-bindgen";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/ravoRhBN33oUZCXNilSHRA6JVCArAeRXMheIOolaGQ=";
+    hash = "sha256-Cu4cZohFqoktEDVhdQfO4nCfOc9Hj1qjGMsluUoBWY0=";
   };
 
-  cargoHash = "sha256-VyQTvt4pBTLEyzOvykpRFlrY3554X4cLLfRA7KjvyAY=";
+  cargoHash = "sha256-nFx53WbOJk1JmMM22W6xLwwkaKa+fCC5H3Qrk804XkQ=";
 
   # Some tests fail because they need network access to install the `wasm32-unknown-unknown` target.
   # However, GitHub Actions ensures a proper build.
