From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] sonora: 0.55.0 -> 0.55.2
Date: Fri, 28 Aug 2026 20:54:47 +0000
Message-ID: <557507.patch.8f0725695a31@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/8f0725695a31a0e29f16152a338d43619fa13180
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205447.quBnjBdsguzcLHkNL8TsXvYh_iznpPO-lBI12GGa-xE@z>

---
 pkgs/by-name/so/sonora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonora/package.nix b/pkgs/by-name/so/sonora/package.nix
index 097e0377a773..24be56e1596c 100644
--- a/pkgs/by-name/so/sonora/package.nix
+++ b/pkgs/by-name/so/sonora/package.nix
@@ -74,15 +74,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   pname = "sonora";
-  version = "0.55.0";
+  version = "0.55.2";
   src = fetchFromGitHub {
     owner = "sonorahq";
     repo = "sonora";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L1UvO9KG1MIkznoli/XjqzmhGR1q7jWBUgT809snOHA=";
+    hash = "sha256-Vq/ucKQ811aIyoa8uhPp8RaTVUhaP6OxsO09jtiX1Sw=";
   };
 
-  cargoHash = "sha256-42CTkYVuYaNbOxbJxpizVdXv5rkDwPgi3z3SEay3glI=";
+  cargoHash = "sha256-sDetFowzT3McNvz7dbumm2PSeDdMOwawZ7rMSPgDsDY=";
 
   env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
     SONORA_SOLOIST_LAUNCHER = soloistLauncher;
