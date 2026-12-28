From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: 1.0.72 -> 1.0.74
Date: Mon, 28 Dec 2026 18:16:44 +0000
Message-ID: <608597.patch.e91b60b463d8@nixpkgs.nixlore.dev>
In-Reply-To: <608597@nixpkgs.nixlore.dev>
References: <608597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608597/commits/e91b60b463d83f350e6dcdd801591eb3b871f11b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk-workspace-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
index 42dc84505673..bc03ee987f42 100644
--- a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dingtalk-workspace-cli";
-  version = "1.0.72";
+  version = "1.0.74";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "DingTalk-Real-AI";
     repo = "dingtalk-workspace-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ChsQhCd6Vz9IaeLc3bF5XhgfOCLuP7GolbQVffEwigo=";
+    hash = "sha256-86gnnX9HgGGAasykV/FH6aPH/RobG5uz68dCBgWfKx4=";
   };
 
   proxyVendor = true;
