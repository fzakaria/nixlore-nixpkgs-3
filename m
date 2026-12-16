From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hongdown: 0.5.3 -> 0.5.4
Date: Wed, 16 Dec 2026 20:36:03 +0000
Message-ID: <603399.patch.2e54c2e42cc8@nixpkgs.nixlore.dev>
In-Reply-To: <603399@nixpkgs.nixlore.dev>
References: <603399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603399/commits/2e54c2e42cc8f843199e2650056c842ffeff66de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hongdown/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hongdown/package.nix b/pkgs/by-name/ho/hongdown/package.nix
index a6bdbf8ec1a9..f8f16f0410fd 100644
--- a/pkgs/by-name/ho/hongdown/package.nix
+++ b/pkgs/by-name/ho/hongdown/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hongdown";
-  version = "0.5.3";
+  version = "0.5.4";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dahlia";
     repo = "hongdown";
     tag = finalAttrs.version;
-    hash = "sha256-yHKOGtm9ApBMry+5IROQxNEySf6q8jHpGlWPRQuDxGA=";
+    hash = "sha256-vxjSKixLPtLDjNXAENO9i9NB6F/7RjyYR6T/aMbUGaI=";
   };
 
-  cargoHash = "sha256-VnNisWSEeyxlPQwsF6I47+jxm64ybwiq48EwpFwz7Pw=";
+  cargoHash = "sha256-IVUfBmiAvjeZbHWmsnUskM1nd2ThJOXBRvXjGcfPxlQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
