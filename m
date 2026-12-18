From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runc: 1.6.0 -> 1.6.1
Date: Fri, 18 Dec 2026 13:11:56 +0000
Message-ID: <604209.patch.100c168a8db6@nixpkgs.nixlore.dev>
In-Reply-To: <604209@nixpkgs.nixlore.dev>
References: <604209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604209/commits/100c168a8db68294e8187037eb594a542edac898
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index 2d790da68dca..cb90e2eb6181 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -16,7 +16,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "runc";
-  version = "1.6.0";
+  version = "1.6.1";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     owner = "opencontainers";
     repo = "runc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mRmD/reiUOQwe6J5leznUJXS1qEzDvo5uYAgPtHggEQ=";
+    hash = "sha256-g5ra3HBavG/VDDkhZEYFRnBR60RFT2R/Hb6oTEH99K8=";
   };
 
   vendorHash = null;
