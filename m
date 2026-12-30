From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.106.6 -> 1.106.7
Date: Wed, 30 Dec 2026 05:47:11 +0000
Message-ID: <609298.patch.03a034243cd0@nixpkgs.nixlore.dev>
In-Reply-To: <609298@nixpkgs.nixlore.dev>
References: <609298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609298/commits/03a034243cd07a54e256ec4ce9a4e3478f5e1d78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.106.6...v1.106.7
Changelog: https://tailscale.com/changelog#client

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
(cherry picked from commit 753c705683c9c844c5423ce3066f4e19d88035fe)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 346f0d52f3f9..e3791d330d16 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -28,7 +28,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tailscale";
-  version = "1.106.6";
+  version = "1.106.7";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ buildGo127Module (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9FwvTcQmyuQhXzEMC9PjOkUShcbxQOZ1Bntwi40AAtg=";
+    hash = "sha256-0fFPkP7hytkOu9AYaIQ+3AgLQ5Bxn+7mk3fOWh9bnlQ=";
   };
 
   vendorHash = "sha256-PDsbDN69ydj47TglvkmNDVDIqYGZP3FRLUtTd4ou+kk=";
