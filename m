From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.106.5 -> 1.106.6
Date: Thu, 17 Dec 2026 04:04:37 +0000
Message-ID: <603502.patch.c91df5903ea6@nixpkgs.nixlore.dev>
In-Reply-To: <603502@nixpkgs.nixlore.dev>
References: <603502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603502/commits/c91df5903ea60e10a9b8332aaf7b40c2a836770b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 32eed9dfbb3a..346f0d52f3f9 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -28,7 +28,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tailscale";
-  version = "1.106.5";
+  version = "1.106.6";
 
   outputs = [
     "out"
@@ -39,10 +39,10 @@ buildGo127Module (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A8aF0VnBCGVS4tUPtZhesNIFZhhA/Yy6vyNmVWJBV3I=";
+    hash = "sha256-9FwvTcQmyuQhXzEMC9PjOkUShcbxQOZ1Bntwi40AAtg=";
   };
 
-  vendorHash = "sha256-NCb6McDN52eo4QAeLyMTg7U7pNPeX91yy85LGv9sNJA=";
+  vendorHash = "sha256-PDsbDN69ydj47TglvkmNDVDIqYGZP3FRLUtTd4ou+kk=";
 
   nativeBuildInputs = [
     makeWrapper
