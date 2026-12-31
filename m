From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: 2.76.0 -> 2.78.0
Date: Thu, 31 Dec 2026 00:20:51 +0000
Message-ID: <609632.patch.4b46a6b38746@nixpkgs.nixlore.dev>
In-Reply-To: <609632@nixpkgs.nixlore.dev>
References: <609632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609632/commits/4b46a6b3874600d49d0a246b6d58eeda905aa8d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 620ced766005..a0a5dba5e277 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.76.0";
+  version = "2.78.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-Nc/XXd6byYysq/s6WKQGKD1e8q/4naMLMS5ULRJQCdg=";
+    hash = "sha256-/jugI3M2UpASaTxI1cUIR0pb318dfv5d7HvWdusaY/4=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-hBU/9xMIa0AgL2UoToIbHU4KHhQDpEUIkirizK1L73E=";
+  vendorHash = "sha256-9M21XDh5P7ObF9Bxo7W1QaUdAFxlXC7Ch9tuMZqlZrk=";
 
   composerNoPlugins = false;
   postInstall = ''
