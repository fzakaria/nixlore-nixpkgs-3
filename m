From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.23 -> 8.1.31
Date: Sat, 19 Dec 2026 08:10:52 +0000
Message-ID: <604568.patch.91062fd72716@nixpkgs.nixlore.dev>
In-Reply-To: <604568@nixpkgs.nixlore.dev>
References: <604568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604568/commits/91062fd72716a4651dae7607ab8d50f5beedd945
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliproxyapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 95efefb111f6..c6192977f655 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,16 +11,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.23";
+  version = "8.1.31";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MqB8aR2GRjB3o5FFb/g2XFBRc5JAFgFn5vSGrp9LMHY=";
+    hash = "sha256-EHuL/g21TV6mA7b0eg1PaEAasC4A1mAW2P8hlmHYWGM=";
   };
 
-  vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
+  vendorHash = "sha256-0Z+YLc70yYGHhsEqqLoHCsZe5n9lIFLiRQ+yzejqDfg=";
 
   subPackages = [ "cmd/server" ];
 
