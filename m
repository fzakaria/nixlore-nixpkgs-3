From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-spreed-signaling: 2.2.0 -> 2.2.1
Date: Wed, 23 Dec 2026 09:25:53 +0000
Message-ID: <606327.patch.06cb646018f2@nixpkgs.nixlore.dev>
In-Reply-To: <606327@nixpkgs.nixlore.dev>
References: <606327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606327/commits/06cb646018f266b7ed6b71cbeda9d2436e504341
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
index 00ed4e5c2401..6cdfa7ccb5c7 100644
--- a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
+++ b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "nextcloud-spreed-signaling";
-  version = "2.2.0";
+  version = "2.2.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "strukturag";
     repo = "nextcloud-spreed-signaling";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xQrfvy96tSe3hm2cYKSMSN23o+VQJ59V9Ighd1FqM30=";
+    hash = "sha256-LR69ZGvkrN7h4SqUdmHQ9+Rv7eOfSVBFu+XKWW05jQ4=";
   };
 
-  vendorHash = "sha256-U3V7RkyoKfdFlgIgkUi7nA1P9N1vXBgwHwCnC13RszQ=";
+  vendorHash = "sha256-OQtOncsUvrTSvPktgXRSg3zdZlGb3tJ7Qf3ROKVJdF8=";
 
   passthru.updateScript = nix-update-script { };
 
