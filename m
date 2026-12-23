From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailcraft: 0.17.1 -> 0.18.0
Date: Wed, 23 Dec 2026 20:18:45 +0000
Message-ID: <606614.patch.125de3acbc6c@nixpkgs.nixlore.dev>
In-Reply-To: <606614@nixpkgs.nixlore.dev>
References: <606614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606614/commits/125de3acbc6cce9f586953b6ff7f02e5b969644b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mailcraft/package.nix b/pkgs/by-name/ma/mailcraft/package.nix
index ea2366633cae..52e1cd705a2f 100644
--- a/pkgs/by-name/ma/mailcraft/package.nix
+++ b/pkgs/by-name/ma/mailcraft/package.nix
@@ -33,7 +33,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mailcraft";
-  version = "0.17.1";
+  version = "0.18.0";
 
   __structuredAttrs = true;
 
@@ -41,10 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "UCS-Care-Group";
     repo = "mailcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PIZQs+PaNnEcSjnCrU17/r3uU5wDMQayW/dBAqfSpI0=";
+    hash = "sha256-60HYTYCj3LHe1dABQz0TkBiLlL+uUNVxsqXicknQX2s=";
   };
 
-  cargoHash = "sha256-slKNznLACCQR4okVq8U29ckwb2KUVLqxFqM9/Zie+0c=";
+  cargoHash = "sha256-pMTFoJQPxoxtx9u3iSUaHPDr93wr8OtAl7T2CqQsqBg=";
 
   cargoBuildFlags = [
     "--package=mailcraft"
