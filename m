From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] bifrost: add Shrub24 to maintainers
Date: Fri, 25 Dec 2026 16:22:14 +0000
Message-ID: <607281.patch.f46ed02e775e@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/f46ed02e775e398550cca7a86e2ab68b0ca3e419
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 pkgs/by-name/bi/bifrost/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index 61806ce39b1c..8cf88021f635 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -139,7 +139,10 @@ buildGo127Module (finalAttrs: {
     homepage = "https://github.com/maximhq/bifrost";
     changelog = "https://github.com/maximhq/bifrost/releases/tag/transports/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ManUtopiK ];
+    maintainers = with lib.maintainers; [
+      ManUtopiK
+      Shrub24
+    ];
     mainProgram = "bifrost-http";
     platforms = lib.platforms.linux;
   };
