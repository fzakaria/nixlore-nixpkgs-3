From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hledger-lsp: 0.4.2 -> 0.4.5
Date: Thu, 24 Dec 2026 22:01:49 +0000
Message-ID: <607062.patch.cdecef7da721@nixpkgs.nixlore.dev>
In-Reply-To: <607062@nixpkgs.nixlore.dev>
References: <607062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607062/commits/cdecef7da72139b778adadc906234ba891bc1599
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hl/hledger-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hl/hledger-lsp/package.nix b/pkgs/by-name/hl/hledger-lsp/package.nix
index 4a8e3da87171..654addc4e5a2 100644
--- a/pkgs/by-name/hl/hledger-lsp/package.nix
+++ b/pkgs/by-name/hl/hledger-lsp/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hledger-lsp";
-  version = "0.4.2";
+  version = "0.4.5";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "juev";
     repo = "hledger-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dc/b9ehUJSLAPiJm8rmuzagiekb3b/wfH+plOPfLBko=";
+    hash = "sha256-JpOY6ZkEUJZo67G8Cp9fYs4Ue0MATwmfCGNo5ai3Hns=";
   };
 
   vendorHash = "sha256-imF6wCMC+5J94TQjZU0SXOwlw5SR/EB60GeYVS3O/iA=";
