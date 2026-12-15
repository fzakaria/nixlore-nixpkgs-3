From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wappalyzergo: 0.3.12 -> 0.3.16
Date: Tue, 15 Dec 2026 19:55:52 +0000
Message-ID: <602928.patch.4d0507ad5719@nixpkgs.nixlore.dev>
In-Reply-To: <602928@nixpkgs.nixlore.dev>
References: <602928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602928/commits/4d0507ad571989aa54ababadb4e5b5b85edf2042
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wappalyzergo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wappalyzergo/package.nix b/pkgs/by-name/wa/wappalyzergo/package.nix
index da720b7249f1..57222d6fa434 100644
--- a/pkgs/by-name/wa/wappalyzergo/package.nix
+++ b/pkgs/by-name/wa/wappalyzergo/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wappalyzergo";
-  version = "0.3.12";
+  version = "0.3.16";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "wappalyzergo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TMd7GKAFKITkOgTFCyRF7RC3CgdMldK8pFbKx4pPj7Q=";
+    hash = "sha256-8MMn66nGPXCwdwtJfOozIze2U0y5BSSFsJc77ha/x3w=";
   };
 
-  vendorHash = "sha256-gL98jxXRPMmyx6LrI2Z4pNMRAh4iEDBXg4I1661enR4=";
+  vendorHash = "sha256-4S6vqrW4b21pGTWcdfhyMZ4+H5oSW+SdRUlvZRBaBrE=";
 
   ldflags = [ "-s" ];
 
