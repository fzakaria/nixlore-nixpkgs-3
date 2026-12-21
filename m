From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecs-agent: 1.108.3 -> 1.108.4
Date: Mon, 21 Dec 2026 21:10:44 +0000
Message-ID: <605716.patch.b0518cd8f93e@nixpkgs.nixlore.dev>
In-Reply-To: <605716@nixpkgs.nixlore.dev>
References: <605716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605716/commits/b0518cd8f93e2640be4c1bd9aeeab7c8fd38f6f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecs-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/ecs-agent/package.nix b/pkgs/by-name/ec/ecs-agent/package.nix
index 38082e1b04dd..9e7d215698e9 100644
--- a/pkgs/by-name/ec/ecs-agent/package.nix
+++ b/pkgs/by-name/ec/ecs-agent/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "amazon-ecs-agent";
-  version = "1.108.3";
+  version = "1.108.4";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "aws";
     repo = "amazon-ecs-agent";
-    hash = "sha256-yEmJnLKzqR7Dg2CN+QBOKZmEMzUsNsTSE6El/QfUbe0=";
+    hash = "sha256-iwtLEkUUqOv41io/Qzh+0iYILvJpVvZ6fZQ17mcEWiA=";
   };
 
   vendorHash = null;
