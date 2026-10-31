From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oras: 1.3.5 -> 1.5.0
Date: Sat, 31 Oct 2026 20:57:10 +0000
Message-ID: <581535.patch.291f4ac2c86a@nixpkgs.nixlore.dev>
In-Reply-To: <581535@nixpkgs.nixlore.dev>
References: <581535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581535/commits/291f4ac2c86a8849a8505b04458b7467270a07d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/oras/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/oras/package.nix b/pkgs/by-name/or/oras/package.nix
index 56891fd1de24..60434d588786 100644
--- a/pkgs/by-name/or/oras/package.nix
+++ b/pkgs/by-name/or/oras/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "oras";
-  version = "1.3.5";
+  version = "1.5.0";
 
   # required for tests
   __darwinAllowLocalNetworking = true;
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "oras-project";
     repo = "oras";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2aey4mLcR7kqbuuoOWB9iO23BW5+3WcyAcadAR4YdPY=";
+    hash = "sha256-//Qi896dYj4ZsFwy5dcleGA3F3C+X4XB+PjUPHjihls=";
   };
 
-  vendorHash = "sha256-/6UP98RQQQbWLT6Q1BKu4QYlfktXbTICV64mBdbpp9k=";
+  vendorHash = "sha256-RpBTVkYLde42jqWU6UVx+CowShRc3I244pcV8xpAfaI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
