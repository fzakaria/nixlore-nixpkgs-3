From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.106.6 -> 1.106.7
Date: Tue, 29 Dec 2026 02:59:10 +0000
Message-ID: <608787.patch.753c705683c9@nixpkgs.nixlore.dev>
In-Reply-To: <608787@nixpkgs.nixlore.dev>
References: <608787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608787/commits/753c705683c9c844c5423ce3066f4e19d88035fe
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.106.6...v1.106.7
Changelog: https://tailscale.com/changelog#client

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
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
