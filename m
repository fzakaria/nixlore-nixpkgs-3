From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] tailscale: 1.106.3 -> 1.106.4
Date: Fri, 01 Jan 2027 09:52:26 +0000
Message-ID: <610097.patch.dc8487d35df4@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/dc8487d35df40b8514d859b092677fc4f96ae3a2
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.106.3...v1.106.4

Changelog: https://tailscale.com/changelog#client
(cherry picked from commit 753fca24ffec8bec92c572541bc886ac1b32f94b)
---
 pkgs/by-name/ta/tailscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 76a52717e81f..25359ad8aaa4 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -28,7 +28,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tailscale";
-  version = "1.106.3";
+  version = "1.106.4";
 
   outputs = [
     "out"
@@ -39,10 +39,10 @@ buildGo127Module (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xdNOzdp+ZI4y2zL4nYnvccFxq/cchQ+S3AG3Qwyf2/w=";
+    hash = "sha256-Mgi9NeM+U/Abkz1HCHg0vTrEOS4FJpASmJBGIvIVnPE=";
   };
 
-  vendorHash = "sha256-OtxkMh/cpH2wN0+yThIRCVgtTwzK7rCqDl0LDgrVEYg=";
+  vendorHash = "sha256-NCb6McDN52eo4QAeLyMTg7U7pNPeX91yy85LGv9sNJA=";
 
   nativeBuildInputs = [
     makeWrapper
