From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsx: 1.5.2 -> 1.5.4
Date: Tue, 22 Dec 2026 08:25:16 +0000
Message-ID: <605910.patch.78d4c0262a21@nixpkgs.nixlore.dev>
In-Reply-To: <605910@nixpkgs.nixlore.dev>
References: <605910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605910/commits/78d4c0262a2142ed67292e2e56a8e609846d3c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tlsx/package.nix b/pkgs/by-name/tl/tlsx/package.nix
index c82a4792b693..14f37d374cac 100644
--- a/pkgs/by-name/tl/tlsx/package.nix
+++ b/pkgs/by-name/tl/tlsx/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsx";
-  version = "1.5.2";
+  version = "1.5.4";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "tlsx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xLxmAljoaoh5TP+ebl8Ud3poEQH4z7MMbPSFKKY/CUo=";
+    hash = "sha256-UMZcEFCVun6p0JK86euAzf9P2LEFyI9dh4vOfLcI5SM=";
   };
 
-  vendorHash = "sha256-DiSKAGzxRM1qcIj1UTlptE1vfWKIMtzRH71aTVwCio8=";
+  vendorHash = "sha256-1z67Iba8y5vzxG+dGnw0fVOoYYO0FsHluQapdYvYZeY=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
