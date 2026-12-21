From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] homebridge: 2.5.1 -> 2.6.0
Date: Mon, 21 Dec 2026 21:35:08 +0000
Message-ID: <605724.patch.d16a9c7a3a4c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/d16a9c7a3a4c9fccd30779ad5fb4935c20367427
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
index 6101b8a1b7a1..e7992922033c 100644
--- a/pkgs/by-name/ho/homebridge/package.nix
+++ b/pkgs/by-name/ho/homebridge/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "homebridge";
-  version = "2.5.1";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wa3Mo/swikn+nmRBpSbSMjQ19qhlEjENhAObBwCYQdU=";
+    hash = "sha256-8ZGXV0h2vGFzOQi5v1RlrWWbZhG8iZgZpNJSYSO2xEc=";
   };
 
-  npmDepsHash = "sha256-PXCRF3ZVsyIitPdAAWNiEOD61a+44yeT/S9sHXOXtIk=";
+  npmDepsHash = "sha256-V/XtBU+rxy4eBPHATZ3aOPx7WZd/S13NG5GD3tTqVMg=";
 
   meta = {
     description = "Lightweight emulator of iOS HomeKit API";
