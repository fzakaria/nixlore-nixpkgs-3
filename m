From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-switch-cli: 5.11.3 -> 5.13.0
Date: Tue, 24 Nov 2026 12:17:10 +0000
Message-ID: <592546.patch.162c4417f341@nixpkgs.nixlore.dev>
In-Reply-To: <592546@nixpkgs.nixlore.dev>
References: <592546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592546/commits/162c4417f341956bf72c190fb3ebf8f32b8f97d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index 384b0fb3a8eb..e1f8474b54c8 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -14,18 +14,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cc-switch-cli";
-  version = "5.11.3";
+  version = "5.13.0";
 
   src = fetchFromGitHub {
     owner = "SaladDay";
     repo = "cc-switch-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xws/t6NKnIwK651uC/IzhGLW90/VZBJtaDX8QzVBFEs=";
+    hash = "sha256-0sbRCQtbR1+54+CByTYdQL0cXAOT+wlMnX9LQ6SiKKM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src-tauri";
 
-  cargoHash = "sha256-VEpDWh8fHG+889IMVFmq2d+6TGStbqdJolD2cpfkjxc=";
+  cargoHash = "sha256-saKyQZ0cKQolA4PphPFcOjex2vB4UBGh+LlL3c4r4UQ=";
 
   nativeBuildInputs = [
     installShellFiles
