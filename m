From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: 1.0.0 -> 1.0.2
Date: Tue, 15 Dec 2026 18:22:39 +0000
Message-ID: <602895.patch.9d3cb059ae56@nixpkgs.nixlore.dev>
In-Reply-To: <602895@nixpkgs.nixlore.dev>
References: <602895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602895/commits/9d3cb059ae56cf3bbbead0e9cfb4ace30ffc6b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
index 5b9ede7b6e0e..bc4abb490ace 100644
--- a/pkgs/by-name/ne/netwatch/package.nix
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netwatch-tui";
-  version = "1.0.0";
+  version = "1.0.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "matthart1983";
     repo = "netwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-maPnP4u2WYZ9pqwB5uZ89k41477nAT7aiLNZkzhWCFU=";
+    hash = "sha256-5rJCKGJcEJgxyuA20vEWSGg1z24tA1Oy2Oag/ahKv/4=";
   };
 
-  cargoHash = "sha256-NG+QRNYORaeFD2aEb2S2+w2Hft2EdrgI23GGU6sul54=";
+  cargoHash = "sha256-DJjO8T6KtgfVufYuiuHoGw55SKrn9L+GjbJlegSKOnE=";
 
   nativeBuildInputs = [ pkg-config ];
 
