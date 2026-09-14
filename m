From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmoncfg: 1.22.1 -> 1.31.0
Date: Mon, 14 Sep 2026 04:12:17 +0000
Message-ID: <563086.patch.10f7e3a82ec7@nixpkgs.nixlore.dev>
In-Reply-To: <563086@nixpkgs.nixlore.dev>
References: <563086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563086/commits/10f7e3a82ec7377dad1198614f49a544dda691b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
index f4c2a628b545..abd565bb3135 100644
--- a/pkgs/by-name/hy/hyprmoncfg/package.nix
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprmoncfg";
-  version = "1.22.1";
+  version = "1.31.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "crmne";
     repo = "hyprmoncfg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G7H/xPfmAcrvyHID95UM9hTBAw5UHSFh3NEJjpsb+sQ=";
+    hash = "sha256-0eGd660eGV0iWoNUuxKFI7eCgXkxsGjsyjuAlTUq9DQ=";
   };
 
-  vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
+  vendorHash = "sha256-kI89KDn0R/ICFvf560+cA2v7eYPIjgiU5dn6HOQPXCg=";
 
   # documentation helper, not meant to be installed
   excludedPackages = [ "scripts/capture-fixture" ];
