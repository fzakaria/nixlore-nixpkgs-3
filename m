From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 1.0.0 -> 1.2.1
Date: Tue, 29 Dec 2026 21:13:10 +0000
Message-ID: <609125.patch.590d20dfcaf9@nixpkgs.nixlore.dev>
In-Reply-To: <609125@nixpkgs.nixlore.dev>
References: <609125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609125/commits/590d20dfcaf92086a0f491ddb6bac89346646811
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index c1595ce633dd..a6cc35c50a43 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -13,16 +13,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "crush";
-  version = "1.0.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WKKrlJgNKlQKR2Z3tD1A3vF1s3Wx6YwywNa6pwGPzvc=";
+    hash = "sha256-ZJlETzt2vtiFf2j71K1qEpmDFp7YsDrykxA8D9os7m0=";
   };
 
-  vendorHash = "sha256-V/F6aH04Kgvp9r6cvKjy4ght6ocDhk2zsgpvUL176iM=";
+  vendorHash = "sha256-GxAC/bST//dly9bZw2KJm0fij6PClZrk2IP/hhM5z/E=";
 
   ldflags = [
     "-s"
