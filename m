From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] desync: 1.2.1 -> 1.3.0
Date: Sun, 11 Jan 2026 05:18:43 +0000
Message-ID: <478929.patch.ffafeb246071@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/ffafeb24607196a3b03496a260b524c37b384293
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 83818938fd77..2d8276cb8920 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "desync";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "desync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-63W7Zz9xA/GYKqCNtuB9ZWZ0dMzfMdACZGJxPwRwEeI=";
+    hash = "sha256-pdeqLoXrdCqt3Qy0Bdfbd4K67T401XW1JFwgMTIQHq0=";
   };
 
-  vendorHash = "sha256-gsUOg8CfvxcKFrBMgCc9UImbhyGiB/XCwK5QDri7hiM=";
+  vendorHash = "sha256-oCZ31aii9HFbhSJpaNibKUIsINMadElUmUCYpa6z8KM=";
 
   ldflags = [ "-X main.version=${finalAttrs.src.tag}" ];
 
