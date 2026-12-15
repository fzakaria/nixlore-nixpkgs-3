From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: 1.22.0 -> 1.22.1
Date: Tue, 15 Dec 2026 17:40:44 +0000
Message-ID: <602873.patch.f80e6b717ed9@nixpkgs.nixlore.dev>
In-Reply-To: <602873@nixpkgs.nixlore.dev>
References: <602873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602873/commits/f80e6b717ed9984729f58f3bbc606741d3042841
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 154ede2750a96f35451fc8b280beec2b7449a323)
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index c47eaf51602f..f853d7a06b2a 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,7 +17,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "grafana-alloy";
-  version = "1.22.0";
+  version = "1.22.1";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "alloy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zo/eZHvo5achk1/Li/1SnFGmbggU+sklV09tsAfBalg=";
+    hash = "sha256-MQYqpMZO/apQ99Q3p8cMJDTCquqIxM06aV+GcyCsh9Y=";
   };
 
   postUnpack = lib.optionalString withBeyla (
@@ -80,7 +80,7 @@ buildGo127Module (finalAttrs: {
   modRoot = "collector";
 
   proxyVendor = true;
-  vendorHash = "sha256-CBLfxNm85Ah6gXHBtgk5tgEozd0fAUjUClv9Ic2AvtM=";
+  vendorHash = "sha256-LPBMvcWP9M8mWUM+buonYnrmT+wa9SyReBnyx6SQIWM=";
 
   subPackages = [ "." ];
 
