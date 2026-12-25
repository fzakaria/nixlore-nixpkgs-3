From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vodozemac-wasm: wasm-bindgen-cli_0_2_100 -> wasm-bindgen-cli_0_2_130
Date: Fri, 25 Dec 2026 23:00:53 +0000
Message-ID: <607431.patch.2b947ac7d0c0@nixpkgs.nixlore.dev>
In-Reply-To: <607431@nixpkgs.nixlore.dev>
References: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431/commits/2b947ac7d0c0b21d63618f2fab2a691757a465cf
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230053.r4SQg_6_xWENZ8KxKeTD4tn0VC9R8GkIYKx6-1DwA6M@z>

following the fluffychat update to 2.12.0, required to fix the build of fluffychat-web
---
 pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix b/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
index ef8a0888a144..9a13ff238382 100644
--- a/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
+++ b/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
@@ -11,7 +11,7 @@
   flutter_rust_bridge_codegen,
   which,
   wasm-pack,
-  wasm-bindgen-cli_0_2_100,
+  wasm-bindgen-cli_0_2_130,
   binaryen,
   writableTmpDirAsHomeHook,
   runCommand,
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
     flutter_rust_bridge_codegen
     which
     wasm-pack
-    wasm-bindgen-cli_0_2_100
+    wasm-bindgen-cli_0_2_130
     binaryen
     writableTmpDirAsHomeHook
     removeReferencesTo
