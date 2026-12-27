From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitcs: 1.2.2 -> 1.3.0
Date: Sun, 27 Dec 2026 05:23:27 +0000
Message-ID: <607923.patch.003528db8281@nixpkgs.nixlore.dev>
In-Reply-To: <607923@nixpkgs.nixlore.dev>
References: <607923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607923/commits/003528db82815783afd01fb4bd0f30284df19808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a1dd19ad86c6385013e16b3b32dea52b0e7b073)
---
 pkgs/by-name/gi/gitcs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitcs/package.nix b/pkgs/by-name/gi/gitcs/package.nix
index 40a697730849..cdf6cca6dfec 100644
--- a/pkgs/by-name/gi/gitcs/package.nix
+++ b/pkgs/by-name/gi/gitcs/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitcs";
-  version = "1.2.2";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "hrtsegv";
     repo = "gitcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mRQfW0sY6la8SyO+zDr/HcakDugRShW/Aea9uj6G/gA=";
+    hash = "sha256-f/wiRE7E57LloRQ6WKRspMjFHrM/zWo7AOg6rGtCNZI=";
   };
 
-  vendorHash = "sha256-bG0BaH8yYp8TUiK/7xvghB4T48LcBEvmF1uvY5eYkww=";
+  vendorHash = "sha256-vavujxInIqpY4tq0qtWUZ4ltM2TVyOIWU8MDrg1Tjrw=";
 
   env.CGO_ENABLED = 0;
 
