From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ethereum: 1.17.11 -> 1.17.12
Date: Wed, 23 Dec 2026 05:22:49 +0000
Message-ID: <606282.patch.43c9d8c5ef0a@nixpkgs.nixlore.dev>
In-Reply-To: <606282@nixpkgs.nixlore.dev>
References: <606282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606282/commits/43c9d8c5ef0ae3f669524253e7e6ab6935fc2988
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ethereum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-ethereum/package.nix b/pkgs/by-name/go/go-ethereum/package.nix
index d933abd79605..5eb3989f4702 100644
--- a/pkgs/by-name/go/go-ethereum/package.nix
+++ b/pkgs/by-name/go/go-ethereum/package.nix
@@ -12,17 +12,17 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "go-ethereum";
-  version = "1.17.11";
+  version = "1.17.12";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "go-ethereum";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0RFIawnGas1UUgZ6PlLAuQ4fnKuzuh+hoUBbsqjlfRc=";
+    hash = "sha256-NuOasPNJNLA3wi6seJtY9vwOxCTDlrbRZvcsRi0lHes=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-OUrjDuHqAReKTue35JXOfAx/y8cTEvQSXSrhuGSADnE=";
+  vendorHash = "sha256-cl9ic7mBLDKipaJ9/BNO0W+RC+Lr0MD2yD3+/9CPASA=";
 
   doCheck = false;
 
