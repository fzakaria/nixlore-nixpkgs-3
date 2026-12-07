From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: 2.73.0 -> 2.76.0
Date: Mon, 07 Dec 2026 22:37:15 +0000
Message-ID: <598983.patch.63d0a86491b6@nixpkgs.nixlore.dev>
In-Reply-To: <598983@nixpkgs.nixlore.dev>
References: <598983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598983/commits/63d0a86491b60f00198ea5a29c3d8fe68bf03117
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 55a41a5fa5ad..620ced766005 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.73.0";
+  version = "2.76.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-Gvxh1cSLLCrna3eY+PmvDDMa23PL4Dq6vaOXT4TAyek=";
+    hash = "sha256-Nc/XXd6byYysq/s6WKQGKD1e8q/4naMLMS5ULRJQCdg=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-co/waQKe8Se5k8r+MovxkeIfampQIsdxcj28dfTUE8k=";
+  vendorHash = "sha256-hBU/9xMIa0AgL2UoToIbHU4KHhQDpEUIkirizK1L73E=";
 
   composerNoPlugins = false;
   postInstall = ''
