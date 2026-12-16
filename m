From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: 1.0.71 -> 1.0.72
Date: Wed, 16 Dec 2026 16:33:01 +0000
Message-ID: <603262.patch.ba23210dc7b8@nixpkgs.nixlore.dev>
In-Reply-To: <603262@nixpkgs.nixlore.dev>
References: <603262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603262/commits/ba23210dc7b8c12ab0671fb375bd7c28123c577d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk-workspace-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
index 9fd626def43f..42dc84505673 100644
--- a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dingtalk-workspace-cli";
-  version = "1.0.71";
+  version = "1.0.72";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "DingTalk-Real-AI";
     repo = "dingtalk-workspace-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kCAcJLSroeckzE8Z1yjf8LBCcakyBURFqSNRVysYyQ=";
+    hash = "sha256-ChsQhCd6Vz9IaeLc3bF5XhgfOCLuP7GolbQVffEwigo=";
   };
 
   proxyVendor = true;
