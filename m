From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-files: 2.2.1 -> 2.2.2
Date: Sat, 02 Jan 2027 00:28:13 +0000
Message-ID: <610372.patch.f8427ffbdd1f@nixpkgs.nixlore.dev>
In-Reply-To: <610372@nixpkgs.nixlore.dev>
References: <610372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610372/commits/f8427ffbdd1f13eb4fd4302dc79b1addbdf0c09a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-files/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
index 54810a98a941..f48487242485 100644
--- a/pkgs/by-name/du/dux-files/package.nix
+++ b/pkgs/by-name/du/dux-files/package.nix
@@ -16,7 +16,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-files";
-  version = "2.2.1";
+  version = "2.2.2";
 
   __structuredAttrs = true;
 
@@ -25,11 +25,11 @@ buildGo127Module (finalAttrs: {
     repo = "dux-files";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-i6M2LOhgk+LsdatM59lsLtDefkV/7pbEXrsuE/mWew8=";
+    hash = "sha256-dv8tNtavLZVuynNViK/XoNu7bhHZzF+TBTLPTw9dw1E=";
   };
 
   modRoot = "core";
-  vendorHash = "sha256-ivhVk8/BTbi+47Z+gkTqqVgClNecGBzAwpvMSxinlvM=";
+  vendorHash = "sha256-vRCE+Uw0ycJuGEPzQrGB3B/UgHpv0mUC/tXpu9Y4wWk=";
 
   subPackages = [ "cmd/dfiles" ];
   tags = [ "withshell" ];
